-- progdb_centro_entretenimiento.sql
-- Proyecto final: Centro de Entretenimiento Familiar (PuellaGame)
-- Fundamentos de Bases de Datos 2027-1, Facultad de Ciencias, UNAM
-- Procedimientos almacenados, funciones y disparadores.
-- Orden de ejecución: ddl_centro_entretenimiento.sql -> dml_centro_entretenimiento.sql -> este archivo.
-- (Los triggers se crean al final para no interferir con la carga masiva del DML.)
-- Requiere PostgreSQL 14+ por CREATE OR REPLACE TRIGGER.

-- ============================== FUNCIONES ==============================

-- i. Función que recibe el identificador de un cliente y regresa su edad (en años cumplidos).
--    Se usa age(), que devuelve el intervalo entre hoy y la fecha de nacimiento,
--    y de ese intervalo se toman solo los años.
CREATE OR REPLACE FUNCTION edad_cliente(p_idcliente int)
RETURNS int
AS $$
DECLARE
    v_fechanac date;
BEGIN
    SELECT FechaNac INTO v_fechanac
    FROM Cliente
    WHERE IdCliente = p_idcliente;

    -- Si el cliente no existe se avisa en lugar de regresar un valor sin sentido
    IF NOT FOUND THEN
        RAISE EXCEPTION 'No existe el cliente con IdCliente = %', p_idcliente;
    END IF;

    RETURN EXTRACT(YEAR FROM age(CURRENT_DATE, v_fechanac))::int;
END;
$$
LANGUAGE plpgsql STABLE;

COMMENT ON FUNCTION edad_cliente(int) IS 'Regresa la edad en años cumplidos del cliente indicado';


-- ii. Función que recibe una sucursal y calcula las ganancias que lleva en el año 2026.
--     Ganancias = (suma de las recargas hechas en la sucursal en 2026)
--               - (suma del valor aproximado de los premios canjeados en la sucursal en 2026).
--     Los premios canjeados están en Obtener; la sucursal y la fecha del canje están en Canje,
--     por eso se unen por su llave (IdCliente, Fecha, Hora).
--     COALESCE convierte en 0 las sumas vacías (sucursal sin recargas o sin canjes).
CREATE OR REPLACE FUNCTION ganancias_sucursal(p_idsucursal int)
RETURNS numeric(12,2)
AS $$
DECLARE
    v_recargas numeric(12,2);
    v_premios  numeric(12,2);
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Sucursal WHERE IdSucursal = p_idsucursal) THEN
        RAISE EXCEPTION 'No existe la sucursal con IdSucursal = %', p_idsucursal;
    END IF;

    -- Dinero que entró por recargas
    SELECT COALESCE(SUM(r.Monto), 0) INTO v_recargas
    FROM Recarga AS r
    WHERE r.IdSucursal = p_idsucursal
      AND EXTRACT(YEAR FROM r.Fecha) = 2026;

    -- Valor de los premios que salieron por canjes
    SELECT COALESCE(SUM(p.ValorAprox), 0) INTO v_premios
    FROM Canje AS c
    JOIN Obtener AS o ON o.IdCliente = c.IdCliente
                     AND o.Fecha = c.Fecha
                     AND o.Hora = c.Hora
    JOIN Premio AS p ON p.IdPremio = o.IdPremio
    WHERE c.IdSucursal = p_idsucursal
      AND EXTRACT(YEAR FROM c.Fecha) = 2026;

    RETURN v_recargas - v_premios;
END;
$$
LANGUAGE plpgsql STABLE;

COMMENT ON FUNCTION ganancias_sucursal(int) IS 'Ganancias de la sucursal en 2026: recargas menos valor de los premios canjeados';


-- ===================== PROCEDIMIENTOS ALMACENADOS =====================

-- i. SP que registra un Gerente.
--    Recibe todos los datos del gerente (y opcionalmente un teléfono y un correo) y los inserta
--    en Gerente, TeléfonoGerente y CorreoGerente.
--    Antes de insertar valida que Nombre, ApellidoP y ApellidoM solo tengan letras
--    (incluye acentos, ü y ñ) separadas por un espacio; si traen números o símbolos se
--    cancela el registro con un mensaje de error.
--    También revisa que la sucursal exista y que no tenga ya un gerente (relación 1:1).
CREATE OR REPLACE PROCEDURE registrar_gerente(
    p_rfc        char(13),
    p_idsucursal int,
    p_curp       char(18),
    p_nombre     varchar(50),
    p_apellidop  varchar(50),
    p_apellidom  varchar(50),
    p_fechanac   date,
    p_fechacontr date,
    p_salario    numeric(12,2),
    p_cedula     varchar(10),
    p_telefono   char(10)     DEFAULT NULL,
    p_correo     varchar(100) DEFAULT NULL
)
AS $$
DECLARE
    -- Una o más palabras formadas solo por letras, separadas por un solo espacio
    v_patron text := '^[A-Za-zÁÉÍÓÚÜÑáéíóúüñ]+( [A-Za-zÁÉÍÓÚÜÑáéíóúüñ]+)*$';
BEGIN
    -- Validación de los campos de nombre
    IF p_nombre IS NULL OR trim(p_nombre) !~ v_patron THEN
        RAISE EXCEPTION 'Nombre inválido: "%". Solo se permiten letras y espacios', p_nombre;
    END IF;

    IF p_apellidop IS NULL OR trim(p_apellidop) !~ v_patron THEN
        RAISE EXCEPTION 'Apellido paterno inválido: "%". Solo se permiten letras y espacios', p_apellidop;
    END IF;

    -- El apellido materno puede omitirse, pero si se da debe ser válido
    IF p_apellidom IS NOT NULL AND trim(p_apellidom) !~ v_patron THEN
        RAISE EXCEPTION 'Apellido materno inválido: "%". Solo se permiten letras y espacios', p_apellidom;
    END IF;

    -- La sucursal debe existir
    IF NOT EXISTS (SELECT 1 FROM Sucursal WHERE IdSucursal = p_idsucursal) THEN
        RAISE EXCEPTION 'No existe la sucursal con IdSucursal = %', p_idsucursal;
    END IF;

    -- Una sucursal solo tiene un gerente
    IF EXISTS (SELECT 1 FROM Gerente WHERE IdSucursal = p_idsucursal) THEN
        RAISE EXCEPTION 'La sucursal % ya tiene un gerente registrado', p_idsucursal;
    END IF;

    -- Inserción del gerente (RFC y CURP en mayúsculas; el resto de restricciones las revisa el DDL)
    INSERT INTO Gerente (RFCGerente, IdSucursal, CURP, Nombre, ApellidoP, ApellidoM,
                         FechaNac, FechaContr, Salario, CédulaProf)
    VALUES (upper(p_rfc), p_idsucursal, upper(p_curp), trim(p_nombre), trim(p_apellidop),
            trim(p_apellidom), p_fechanac, p_fechacontr, p_salario, p_cedula);

    -- Atributos multivaluados opcionales
    IF p_telefono IS NOT NULL THEN
        INSERT INTO TeléfonoGerente (RFCGerente, Teléfono) VALUES (upper(p_rfc), p_telefono);
    END IF;

    IF p_correo IS NOT NULL THEN
        INSERT INTO CorreoGerente (RFCGerente, Correo) VALUES (upper(p_rfc), p_correo);
    END IF;

    RAISE NOTICE 'Gerente % % registrado en la sucursal %', trim(p_nombre), trim(p_apellidop), p_idsucursal;
END;
$$
LANGUAGE plpgsql;


-- ii. SP que elimina un premio a través de su id, junto con todas sus referencias.
--     El premio se referencia en:
--       - Disponer (inventario de cada sucursal)
--       - Obtener  (premios entregados en cada canje)
--     Como las llaves foráneas son ON DELETE RESTRICT, primero se borran esas filas.
--     Además, cada Canje guarda CantidadPremios; al quitar el premio de un canje se
--     descuenta esa cantidad, y si el canje se queda sin premios (CantidadPremios
--     quedaría en 0 y violaría su CHECK > 0) el canje también se elimina.
CREATE OR REPLACE PROCEDURE eliminar_premio(p_idpremio int)
AS $$
DECLARE
    r           record;
    v_obtener   int := 0;
    v_disponer  int;
    v_canjes    int := 0;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Premio WHERE IdPremio = p_idpremio) THEN
        RAISE EXCEPTION 'No existe el premio con IdPremio = %', p_idpremio;
    END IF;

    -- 1. Recorrer cada canje donde se entregó el premio (y cuántas veces se entregó)
    FOR r IN SELECT IdCliente, Fecha, Hora, COUNT(*) AS veces
             FROM Obtener
             WHERE IdPremio = p_idpremio
             GROUP BY IdCliente, Fecha, Hora
    LOOP
        -- Quitar el premio de ese canje
        DELETE FROM Obtener
        WHERE IdPremio = p_idpremio
          AND IdCliente = r.IdCliente AND Fecha = r.Fecha AND Hora = r.Hora;
        v_obtener := v_obtener + r.veces;

        IF EXISTS (SELECT 1 FROM Obtener
                   WHERE IdCliente = r.IdCliente AND Fecha = r.Fecha AND Hora = r.Hora) THEN
            -- El canje conserva otros premios: se descuenta la cantidad
            UPDATE Canje
            SET CantidadPremios = GREATEST(CantidadPremios - r.veces, 1)
            WHERE IdCliente = r.IdCliente AND Fecha = r.Fecha AND Hora = r.Hora;
        ELSE
            -- El canje solo tenía este premio: se elimina el canje
            DELETE FROM Canje
            WHERE IdCliente = r.IdCliente AND Fecha = r.Fecha AND Hora = r.Hora;
            v_canjes := v_canjes + 1;
        END IF;
    END LOOP;

    -- 2. Quitar el premio del inventario de todas las sucursales
    DELETE FROM Disponer WHERE IdPremio = p_idpremio;
    GET DIAGNOSTICS v_disponer = ROW_COUNT;

    -- 3. Finalmente, eliminar el premio
    DELETE FROM Premio WHERE IdPremio = p_idpremio;

    RAISE NOTICE 'Premio % eliminado: % filas de Obtener, % de Disponer y % canjes que quedaron vacíos',
        p_idpremio, v_obtener, v_disponer, v_canjes;
END;
$$
LANGUAGE plpgsql;


-- ============================ DISPARADORES ============================


-- i. Trigger que actualiza el stock de los premios cada vez que un cliente canjea un premio.
--    Cada premio canjeado es una fila en Obtener; la sucursal del canje está en Canje.
--    El stock de cada premio por sucursal es Disponer.Cantidad.
--    Al insertar en Obtener se descuenta 1 del stock de ese premio en esa sucursal.
--    Si la sucursal no maneja el premio o ya no le quedan, se cancela el canje con un error.
CREATE OR REPLACE FUNCTION actualizar_stock_premio()
RETURNS TRIGGER
AS $$
DECLARE
    v_idsucursal int;
    v_cantidad   int;
BEGIN
    -- Sucursal donde se hizo el canje
    SELECT IdSucursal INTO v_idsucursal
    FROM Canje
    WHERE IdCliente = NEW.IdCliente AND Fecha = NEW.Fecha AND Hora = NEW.Hora;

    -- Stock actual del premio en esa sucursal (FOR UPDATE bloquea la fila hasta terminar)
    SELECT Cantidad INTO v_cantidad
    FROM Disponer
    WHERE IdPremio = NEW.IdPremio AND IdSucursal = v_idsucursal
    FOR UPDATE;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'La sucursal % no maneja el premio %', v_idsucursal, NEW.IdPremio;
    END IF;

    IF v_cantidad = 0 THEN
        RAISE EXCEPTION 'No hay stock del premio % en la sucursal %', NEW.IdPremio, v_idsucursal;
    END IF;

    UPDATE Disponer
    SET Cantidad = Cantidad - 1
    WHERE IdPremio = NEW.IdPremio AND IdSucursal = v_idsucursal;

    RETURN NEW;
END;
$$
LANGUAGE plpgsql;

COMMENT ON FUNCTION actualizar_stock_premio() IS 'Descuenta del stock de la sucursal (Disponer.Cantidad) cada premio canjeado';

CREATE OR REPLACE TRIGGER trg_stock_premio
AFTER INSERT
ON Obtener
FOR EACH ROW
EXECUTE PROCEDURE actualizar_stock_premio();

COMMENT ON TRIGGER trg_stock_premio ON Obtener IS 'Actualiza el stock del premio cada vez que un cliente lo canjea';


-- ii. Trigger que calcula el saldo de cada tarjeta.
--     El saldo cambia en dos casos:
--       - Recarga: el saldo aumenta en el monto recargado.
--       - Partida: el saldo disminuye en el costo del juego de la máquina donde se jugó
--         (Partida -> Máquina -> Juego.Costo).
--     No se permite jugar con saldo insuficiente ni con una tarjeta inactiva.

-- Función auxiliar: costo del juego que tiene una máquina
CREATE OR REPLACE FUNCTION costo_maquina(p_idmaquina int)
RETURNS numeric(12,2)
AS $$
    SELECT j.Costo
    FROM Máquina AS m
    JOIN Juego AS j ON j.IdJuego = m.IdJuego
    WHERE m.IdMáquina = p_idmaquina;
$$
LANGUAGE sql STABLE;

COMMENT ON FUNCTION costo_maquina(int) IS 'Regresa el costo del juego que tiene la máquina indicada';


-- Saldo por recargas
CREATE OR REPLACE FUNCTION saldo_por_recarga()
RETURNS TRIGGER
AS $$
BEGIN
    UPDATE Tarjeta
    SET Saldo = Saldo + NEW.Monto
    WHERE IdTarjeta = NEW.IdTarjeta;

    RETURN NEW;
END;
$$
LANGUAGE plpgsql;

COMMENT ON FUNCTION saldo_por_recarga() IS 'Suma al saldo de la tarjeta el monto de cada recarga';

CREATE OR REPLACE TRIGGER trg_saldo_recarga
AFTER INSERT
ON Recarga
FOR EACH ROW
EXECUTE PROCEDURE saldo_por_recarga();

COMMENT ON TRIGGER trg_saldo_recarga ON Recarga IS 'Aumenta el saldo de la tarjeta cada vez que se recarga';


-- Saldo por partidas
CREATE OR REPLACE FUNCTION saldo_por_partida()
RETURNS TRIGGER
AS $$
DECLARE
    v_costo  numeric(12,2);
    v_saldo  numeric(12,2);
    v_estado varchar(50);
BEGIN
    -- Costo del juego de la máquina donde se jugó
    v_costo := costo_maquina(NEW.IdMáquina);

    -- Saldo y estado actuales de la tarjeta (FOR UPDATE bloquea la fila hasta terminar)
    SELECT Saldo, Estado INTO v_saldo, v_estado
    FROM Tarjeta
    WHERE IdTarjeta = NEW.IdTarjeta
    FOR UPDATE;

    IF v_estado = 'Inactiva' THEN
        RAISE EXCEPTION 'La tarjeta % está inactiva, no puede jugar', NEW.IdTarjeta;
    END IF;

    IF v_saldo < v_costo THEN
        RAISE EXCEPTION 'Saldo insuficiente en la tarjeta %: tiene $% y el juego cuesta $%',
            NEW.IdTarjeta, v_saldo, v_costo;
    END IF;

    UPDATE Tarjeta
    SET Saldo = Saldo - v_costo
    WHERE IdTarjeta = NEW.IdTarjeta;

    RETURN NEW;
END;
$$
LANGUAGE plpgsql;

COMMENT ON FUNCTION saldo_por_partida() IS 'Cobra a la tarjeta el costo del juego de cada partida, si tiene saldo y está activa';

CREATE OR REPLACE TRIGGER trg_saldo_partida
AFTER INSERT
ON Partida
FOR EACH ROW
EXECUTE PROCEDURE saldo_por_partida();

COMMENT ON TRIGGER trg_saldo_partida ON Partida IS 'Descuenta del saldo de la tarjeta el costo de cada partida';
