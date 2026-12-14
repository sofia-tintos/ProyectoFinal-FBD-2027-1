
-- Tablas
CREATE TABLE Sucursal (
    IdSucursal int,
    Nombre varchar(100),
    Teléfono char(10),
    Estado varchar(50),
    NumInt varchar(20),
    Calle varchar(100),
    NumExt varchar(20),
    Colonia varchar(50)
);

CREATE TABLE HorarioSucursal (
    IdSucursal int,
    Horario varchar(50)
);

CREATE TABLE Cliente (
    IdCliente int,
    Nombre varchar(50),
    ApellidoM varchar(50),
    ApellidoP varchar(50),
    FechaNac date,
    Sexo char(1)
);

CREATE TABLE TeléfonoCliente (
    IdCliente int,
    Teléfono char(10)
);

CREATE TABLE CorreoCliente (
    IdCliente int,
    Correo varchar(100)
);

CREATE TABLE Premio (
    IdPremio int,
    Nombre varchar(100),
    ValorAprox numeric(12,2),
    Categoría varchar(50),
    PuntosNec int,
    RangoEdad varchar(50)
);

CREATE TABLE Juego (
    IdJuego int,
    Nombre varchar(100),
    Tipo varchar(50),
    Costo numeric(12,2)
);

CREATE TABLE EncargadoPremios (
    RFCEncargado char(13),
    IdSucursal int,
    CURP char(18),
    Nombre varchar(50),
    ApellidoP varchar(50),
    ApellidoM varchar(50),
    FechaNac date,
    FechaContr date,
    Salario numeric(12,2),
    Horario varchar(100)
);

CREATE TABLE TeléfonoEncargadoPremios (
    RFCEncargado char(13),
    Teléfono char(10)
);

CREATE TABLE CorreoEncargadoPremios (
    RFCEncargado char(13),
    Correo varchar(100)
);

CREATE TABLE Cajero (
    RFCCajero char(13),
    IdSucursal int,
    CURP char(18),
    Nombre varchar(50),
    ApellidoP varchar(50),
    ApellidoM varchar(50),
    FechaNac date,
    FechaContr date,
    Salario numeric(12,2),
    Horario varchar(100)
);

CREATE TABLE TeléfonoCajero (
    RFCCajero char(13),
    Teléfono char(10)
);

CREATE TABLE CorreoCajero (
    RFCCajero char(13),
    Correo varchar(100)
);

CREATE TABLE Gerente (
    RFCGerente char(13),
    IdSucursal int,
    CURP char(18),
    Nombre varchar(50),
    ApellidoP varchar(50),
    ApellidoM varchar(50),
    FechaNac date,
    FechaContr date,
    Salario numeric(12,2),
    CédulaProf varchar(10)
);

CREATE TABLE TeléfonoGerente (
    RFCGerente char(13),
    Teléfono char(10)
);

CREATE TABLE CorreoGerente (
    RFCGerente char(13),
    Correo varchar(100)
);

CREATE TABLE Técnico (
    RFCTécnico char(13),
    IdSucursal int,
    CURP char(18),
    Nombre varchar(50),
    ApellidoP varchar(50),
    ApellidoM varchar(50),
    FechaNac date,
    FechaContr date,
    Salario numeric(12,2),
    Especialidad varchar(50)
);

CREATE TABLE TeléfonoTécnico (
    RFCTécnico char(13),
    Teléfono char(10)
);

CREATE TABLE CorreoTécnico (
    RFCTécnico char(13),
    Correo varchar(100)
);

CREATE TABLE CertificaciónTécnico (
    RFCTécnico char(13),
    Certificación varchar(100)
);

CREATE TABLE Disponer (
    IdPremio int,
    IdSucursal int,
    Cantidad int
);

CREATE TABLE Tarjeta (
    IdTarjeta int,
    IdCliente int,
    Puntos int,
    Saldo numeric(12,2),
    Estado varchar(50)
);

CREATE TABLE Recarga (
    IdTarjeta int,
    Fecha date,
    Hora time,
    IdSucursal int,
    Monto numeric(12,2),
    MetodoDePago varchar(50)
);

CREATE TABLE Canje (
    IdCliente int,
    Fecha date,
    Hora time,
    IdSucursal int,
    CantidadPremios int,
    PuntosUtilizados int
);

CREATE TABLE Obtener (
    IdPremio int,
    IdCliente int,
    Fecha date,
    Hora time
);

CREATE TABLE Máquina (
    IdMáquina int,
    IdSucursal int,
    IdJuego int,
    Estado varchar(50)
);

CREATE TABLE Partida (
    IdTarjeta int,
    Fecha date,
    Hora time,
    IdMáquina int,
    Puntaje int,
    PuntosGanados int
);

CREATE TABLE Mantenimiento (
    IdMáquina int,
    Tipo varchar(50),
    Fecha date,
    RFCTécnico char(13),
    Descripción varchar(500)
);



-- NOT NULL
ALTER TABLE Sucursal
    ALTER COLUMN Nombre SET NOT NULL;

ALTER TABLE Sucursal
    ALTER COLUMN Teléfono SET NOT NULL;

ALTER TABLE Sucursal
    ALTER COLUMN Estado SET NOT NULL;

ALTER TABLE Sucursal
    ALTER COLUMN Calle SET NOT NULL;

ALTER TABLE Sucursal
    ALTER COLUMN NumExt SET NOT NULL;

ALTER TABLE Sucursal
    ALTER COLUMN Colonia SET NOT NULL;

ALTER TABLE Cliente
    ALTER COLUMN Nombre SET NOT NULL;

ALTER TABLE Cliente
    ALTER COLUMN ApellidoP SET NOT NULL;

ALTER TABLE Cliente
    ALTER COLUMN FechaNac SET NOT NULL;

ALTER TABLE Cliente
    ALTER COLUMN Sexo SET NOT NULL;

ALTER TABLE Premio
    ALTER COLUMN Nombre SET NOT NULL;

ALTER TABLE Premio
    ALTER COLUMN ValorAprox SET NOT NULL;

ALTER TABLE Premio
    ALTER COLUMN Categoría SET NOT NULL;

ALTER TABLE Premio
    ALTER COLUMN PuntosNec SET NOT NULL;

ALTER TABLE Premio
    ALTER COLUMN RangoEdad SET NOT NULL;

ALTER TABLE Juego
    ALTER COLUMN Nombre SET NOT NULL;

ALTER TABLE Juego
    ALTER COLUMN Tipo SET NOT NULL;

ALTER TABLE Juego
    ALTER COLUMN Costo SET NOT NULL;

ALTER TABLE EncargadoPremios
    ALTER COLUMN IdSucursal SET NOT NULL;

ALTER TABLE EncargadoPremios
    ALTER COLUMN CURP SET NOT NULL;

ALTER TABLE EncargadoPremios
    ALTER COLUMN Nombre SET NOT NULL;

ALTER TABLE EncargadoPremios
    ALTER COLUMN ApellidoP SET NOT NULL;

ALTER TABLE EncargadoPremios
    ALTER COLUMN FechaNac SET NOT NULL;

ALTER TABLE EncargadoPremios
    ALTER COLUMN FechaContr SET NOT NULL;

ALTER TABLE EncargadoPremios
    ALTER COLUMN Salario SET NOT NULL;

ALTER TABLE EncargadoPremios
    ALTER COLUMN Horario SET NOT NULL;

ALTER TABLE Cajero
    ALTER COLUMN IdSucursal SET NOT NULL;

ALTER TABLE Cajero
    ALTER COLUMN CURP SET NOT NULL;

ALTER TABLE Cajero
    ALTER COLUMN Nombre SET NOT NULL;

ALTER TABLE Cajero
    ALTER COLUMN ApellidoP SET NOT NULL;

ALTER TABLE Cajero
    ALTER COLUMN FechaNac SET NOT NULL;

ALTER TABLE Cajero
    ALTER COLUMN FechaContr SET NOT NULL;

ALTER TABLE Cajero
    ALTER COLUMN Salario SET NOT NULL;

ALTER TABLE Cajero
    ALTER COLUMN Horario SET NOT NULL;

ALTER TABLE Gerente
    ALTER COLUMN IdSucursal SET NOT NULL;

ALTER TABLE Gerente
    ALTER COLUMN CURP SET NOT NULL;

ALTER TABLE Gerente
    ALTER COLUMN Nombre SET NOT NULL;

ALTER TABLE Gerente
    ALTER COLUMN ApellidoP SET NOT NULL;

ALTER TABLE Gerente
    ALTER COLUMN FechaNac SET NOT NULL;

ALTER TABLE Gerente
    ALTER COLUMN FechaContr SET NOT NULL;

ALTER TABLE Gerente
    ALTER COLUMN Salario SET NOT NULL;

ALTER TABLE Gerente
    ALTER COLUMN CédulaProf SET NOT NULL;

ALTER TABLE Técnico
    ALTER COLUMN IdSucursal SET NOT NULL;

ALTER TABLE Técnico
    ALTER COLUMN CURP SET NOT NULL;

ALTER TABLE Técnico
    ALTER COLUMN Nombre SET NOT NULL;

ALTER TABLE Técnico
    ALTER COLUMN ApellidoP SET NOT NULL;

ALTER TABLE Técnico
    ALTER COLUMN FechaNac SET NOT NULL;

ALTER TABLE Técnico
    ALTER COLUMN FechaContr SET NOT NULL;

ALTER TABLE Técnico
    ALTER COLUMN Salario SET NOT NULL;

ALTER TABLE Técnico
    ALTER COLUMN Especialidad SET NOT NULL;

ALTER TABLE Disponer
    ALTER COLUMN Cantidad SET NOT NULL;

ALTER TABLE Tarjeta
    ALTER COLUMN IdCliente SET NOT NULL;

ALTER TABLE Tarjeta
    ALTER COLUMN Puntos SET NOT NULL;

ALTER TABLE Tarjeta
    ALTER COLUMN Saldo SET NOT NULL;

ALTER TABLE Tarjeta
    ALTER COLUMN Estado SET NOT NULL;

ALTER TABLE Recarga
    ALTER COLUMN IdSucursal SET NOT NULL;

ALTER TABLE Recarga
    ALTER COLUMN Monto SET NOT NULL;

ALTER TABLE Recarga
    ALTER COLUMN MetodoDePago SET NOT NULL;

ALTER TABLE Canje
    ALTER COLUMN IdSucursal SET NOT NULL;

ALTER TABLE Canje
    ALTER COLUMN CantidadPremios SET NOT NULL;

ALTER TABLE Canje
    ALTER COLUMN PuntosUtilizados SET NOT NULL;

ALTER TABLE Máquina
    ALTER COLUMN IdSucursal SET NOT NULL;

ALTER TABLE Máquina
    ALTER COLUMN IdJuego SET NOT NULL;

ALTER TABLE Máquina
    ALTER COLUMN Estado SET NOT NULL;

ALTER TABLE Partida
    ALTER COLUMN IdMáquina SET NOT NULL;

ALTER TABLE Partida
    ALTER COLUMN Puntaje SET NOT NULL;

ALTER TABLE Partida
    ALTER COLUMN PuntosGanados SET NOT NULL;

ALTER TABLE Mantenimiento
    ALTER COLUMN RFCTécnico SET NOT NULL;

ALTER TABLE Mantenimiento
    ALTER COLUMN Descripción SET NOT NULL;


-- Valores por defecto
ALTER TABLE Disponer
    ALTER COLUMN Cantidad SET DEFAULT 0;

ALTER TABLE Tarjeta
    ALTER COLUMN Puntos SET DEFAULT 0;

ALTER TABLE Tarjeta
    ALTER COLUMN Saldo SET DEFAULT 0;

ALTER TABLE Recarga
    ALTER COLUMN Fecha SET DEFAULT CURRENT_DATE;

ALTER TABLE Recarga
    ALTER COLUMN Hora SET DEFAULT LOCALTIME(0);

ALTER TABLE Canje
    ALTER COLUMN Fecha SET DEFAULT CURRENT_DATE;

ALTER TABLE Canje
    ALTER COLUMN Hora SET DEFAULT LOCALTIME(0);

ALTER TABLE Partida
    ALTER COLUMN Fecha SET DEFAULT CURRENT_DATE;

ALTER TABLE Partida
    ALTER COLUMN Hora SET DEFAULT LOCALTIME(0);

ALTER TABLE Partida
    ALTER COLUMN PuntosGanados SET DEFAULT 0;


-- Llaves primarias
ALTER TABLE Sucursal
    ADD CONSTRAINT pk_sucursal PRIMARY KEY (IdSucursal);

ALTER TABLE HorarioSucursal
    ADD CONSTRAINT pk_horariosucursal PRIMARY KEY (IdSucursal, Horario);

ALTER TABLE Cliente
    ADD CONSTRAINT pk_cliente PRIMARY KEY (IdCliente);

ALTER TABLE TeléfonoCliente
    ADD CONSTRAINT pk_teléfonocliente PRIMARY KEY (IdCliente, Teléfono);

ALTER TABLE CorreoCliente
    ADD CONSTRAINT pk_correocliente PRIMARY KEY (IdCliente, Correo);

ALTER TABLE Premio
    ADD CONSTRAINT pk_premio PRIMARY KEY (IdPremio);

ALTER TABLE Juego
    ADD CONSTRAINT pk_juego PRIMARY KEY (IdJuego);

ALTER TABLE EncargadoPremios
    ADD CONSTRAINT pk_encargadopremios PRIMARY KEY (RFCEncargado);

ALTER TABLE TeléfonoEncargadoPremios
    ADD CONSTRAINT pk_teléfonoencargadopremios PRIMARY KEY (RFCEncargado, Teléfono);

ALTER TABLE CorreoEncargadoPremios
    ADD CONSTRAINT pk_correoencargadopremios PRIMARY KEY (RFCEncargado, Correo);

ALTER TABLE Cajero
    ADD CONSTRAINT pk_cajero PRIMARY KEY (RFCCajero);

ALTER TABLE TeléfonoCajero
    ADD CONSTRAINT pk_teléfonocajero PRIMARY KEY (RFCCajero, Teléfono);

ALTER TABLE CorreoCajero
    ADD CONSTRAINT pk_correocajero PRIMARY KEY (RFCCajero, Correo);

ALTER TABLE Gerente
    ADD CONSTRAINT pk_gerente PRIMARY KEY (RFCGerente);

ALTER TABLE TeléfonoGerente
    ADD CONSTRAINT pk_teléfonogerente PRIMARY KEY (RFCGerente, Teléfono);

ALTER TABLE CorreoGerente
    ADD CONSTRAINT pk_correogerente PRIMARY KEY (RFCGerente, Correo);

ALTER TABLE Técnico
    ADD CONSTRAINT pk_técnico PRIMARY KEY (RFCTécnico);

ALTER TABLE TeléfonoTécnico
    ADD CONSTRAINT pk_teléfonotécnico PRIMARY KEY (RFCTécnico, Teléfono);

ALTER TABLE CorreoTécnico
    ADD CONSTRAINT pk_correotécnico PRIMARY KEY (RFCTécnico, Correo);

ALTER TABLE CertificaciónTécnico
    ADD CONSTRAINT pk_certificacióntécnico PRIMARY KEY (RFCTécnico, Certificación);

ALTER TABLE Disponer
    ADD CONSTRAINT pk_disponer PRIMARY KEY (IdPremio, IdSucursal);

ALTER TABLE Tarjeta
    ADD CONSTRAINT pk_tarjeta PRIMARY KEY (IdTarjeta);

ALTER TABLE Recarga
    ADD CONSTRAINT pk_recarga PRIMARY KEY (IdTarjeta, Fecha, Hora);

ALTER TABLE Canje
    ADD CONSTRAINT pk_canje PRIMARY KEY (IdCliente, Fecha, Hora);

ALTER TABLE Obtener
    ADD CONSTRAINT pk_obtener PRIMARY KEY (IdPremio, IdCliente, Fecha, Hora);

ALTER TABLE Máquina
    ADD CONSTRAINT pk_máquina PRIMARY KEY (IdMáquina);

ALTER TABLE Partida
    ADD CONSTRAINT pk_partida PRIMARY KEY (IdTarjeta, Fecha, Hora);

ALTER TABLE Mantenimiento
    ADD CONSTRAINT pk_mantenimiento PRIMARY KEY (IdMáquina, Tipo, Fecha);


-- Llaves candidatas
ALTER TABLE EncargadoPremios
    ADD CONSTRAINT uq_encargadopremios_curp UNIQUE (CURP);

ALTER TABLE Cajero
    ADD CONSTRAINT uq_cajero_curp UNIQUE (CURP);

ALTER TABLE Gerente
    ADD CONSTRAINT uq_gerente_curp UNIQUE (CURP);

-- Un gerente por sucursal (Administrar 1:1)
ALTER TABLE Gerente
    ADD CONSTRAINT uq_gerente_idsucursal UNIQUE (IdSucursal);

ALTER TABLE Técnico
    ADD CONSTRAINT uq_técnico_curp UNIQUE (CURP);

-- Un cliente tiene a lo más una tarjeta (Tener 1:1)
ALTER TABLE Tarjeta
    ADD CONSTRAINT uq_tarjeta_idcliente UNIQUE (IdCliente);


-- Restricciones de dominio
ALTER TABLE Sucursal
    ADD CONSTRAINT chk_sucursal_idsucursal CHECK (IdSucursal > 0);

ALTER TABLE Sucursal
    ADD CONSTRAINT chk_sucursal_nombre CHECK (length(trim(Nombre)) > 0);

ALTER TABLE Sucursal
    ADD CONSTRAINT chk_sucursal_teléfono CHECK (Teléfono ~ '^[0-9]{10}$');

ALTER TABLE Sucursal
    ADD CONSTRAINT chk_sucursal_estado CHECK (length(trim(Estado)) > 0);

ALTER TABLE Sucursal
    ADD CONSTRAINT chk_sucursal_calle CHECK (length(trim(Calle)) > 0);

ALTER TABLE Sucursal
    ADD CONSTRAINT chk_sucursal_numext CHECK (length(trim(NumExt)) > 0);

ALTER TABLE Sucursal
    ADD CONSTRAINT chk_sucursal_colonia CHECK (length(trim(Colonia)) > 0);

ALTER TABLE Sucursal
    ADD CONSTRAINT chk_sucursal_numint CHECK (length(trim(NumInt)) > 0);

ALTER TABLE HorarioSucursal
    ADD CONSTRAINT chk_horariosucursal_horario CHECK (length(trim(Horario)) > 0);

ALTER TABLE Cliente
    ADD CONSTRAINT chk_cliente_idcliente CHECK (IdCliente > 0);

ALTER TABLE Cliente
    ADD CONSTRAINT chk_cliente_nombre CHECK (length(trim(Nombre)) > 0);

ALTER TABLE Cliente
    ADD CONSTRAINT chk_cliente_apellidop CHECK (length(trim(ApellidoP)) > 0);

ALTER TABLE Cliente
    ADD CONSTRAINT chk_cliente_apellidom CHECK (length(trim(ApellidoM)) > 0);

ALTER TABLE Cliente
    ADD CONSTRAINT chk_cliente_fechanac CHECK (FechaNac < CURRENT_DATE);

-- F = femenino, M = masculino, N = no binario
ALTER TABLE Cliente
    ADD CONSTRAINT chk_cliente_sexo CHECK (Sexo IN ('F','M','N'));

ALTER TABLE TeléfonoCliente
    ADD CONSTRAINT chk_teléfonocliente_teléfono CHECK (Teléfono ~ '^[0-9]{10}$');

ALTER TABLE CorreoCliente
    ADD CONSTRAINT chk_correocliente_correo CHECK (Correo ~ '^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$');

ALTER TABLE CorreoCliente
    ADD CONSTRAINT chk_correocliente_correo_2 CHECK (length(trim(Correo)) > 0);

ALTER TABLE Premio
    ADD CONSTRAINT chk_premio_idpremio CHECK (IdPremio > 0);

ALTER TABLE Premio
    ADD CONSTRAINT chk_premio_nombre CHECK (length(trim(Nombre)) > 0);

ALTER TABLE Premio
    ADD CONSTRAINT chk_premio_valoraprox CHECK (ValorAprox >= 0);

ALTER TABLE Premio
    ADD CONSTRAINT chk_premio_categoria CHECK (Categoría IN ('Bajo','Medio','Grande'));

ALTER TABLE Premio
    ADD CONSTRAINT chk_premio_categoria_2 CHECK (length(trim(Categoría)) > 0);

ALTER TABLE Premio
    ADD CONSTRAINT chk_premio_categoria_puntosnec CHECK (
        (Categoría = 'Bajo' AND PuntosNec BETWEEN 20 AND 1000) OR
        (Categoría = 'Medio' AND PuntosNec BETWEEN 1001 AND 3999) OR
        (Categoría = 'Grande' AND PuntosNec >= 4000)
    );

ALTER TABLE Premio
    ADD CONSTRAINT chk_premio_puntosnec CHECK (PuntosNec >= 20);

ALTER TABLE Premio
    ADD CONSTRAINT chk_premio_rangoedad CHECK (RangoEdad IN ('3-12 Infantil','3-17 Juvenil','18+ Adulto'));

ALTER TABLE Premio
    ADD CONSTRAINT chk_premio_rangoedad_2 CHECK (length(trim(RangoEdad)) > 0);

ALTER TABLE Juego
    ADD CONSTRAINT chk_juego_idjuego CHECK (IdJuego > 0);

ALTER TABLE Juego
    ADD CONSTRAINT chk_juego_nombre CHECK (length(trim(Nombre)) > 0);

ALTER TABLE Juego
    ADD CONSTRAINT chk_juego_tipo CHECK (Tipo IN ('Destreza','Velocidad','Disparos','Ritmo'));

ALTER TABLE Juego
    ADD CONSTRAINT chk_juego_tipo_2 CHECK (length(trim(Tipo)) > 0);

ALTER TABLE Juego
    ADD CONSTRAINT chk_juego_costo CHECK (Costo >= 0);

ALTER TABLE Juego
    ADD CONSTRAINT chk_juego_costo_2 CHECK (Costo % 10 = 0);

ALTER TABLE EncargadoPremios
    ADD CONSTRAINT chk_encargadopremios_rfcencargado CHECK (RFCEncargado ~ '^[A-ZÑ&]{4}[0-9]{6}[A-Z0-9]{3}$');

ALTER TABLE EncargadoPremios
    ADD CONSTRAINT chk_encargadopremios_curp CHECK (CURP ~ '^[A-Z]{4}[0-9]{6}[HMN][A-Z]{5}[A-Z0-9][0-9]$');

ALTER TABLE EncargadoPremios
    ADD CONSTRAINT chk_encargadopremios_nombre CHECK (length(trim(Nombre)) > 0);

ALTER TABLE EncargadoPremios
    ADD CONSTRAINT chk_encargadopremios_apellidop CHECK (length(trim(ApellidoP)) > 0);

ALTER TABLE EncargadoPremios
    ADD CONSTRAINT chk_encargadopremios_apellidom CHECK (length(trim(ApellidoM)) > 0);

ALTER TABLE EncargadoPremios
    ADD CONSTRAINT chk_encargadopremios_fechanac CHECK (FechaNac < CURRENT_DATE);

ALTER TABLE EncargadoPremios
    ADD CONSTRAINT chk_encargadopremios_fechacontr CHECK (FechaContr <= CURRENT_DATE);

ALTER TABLE EncargadoPremios
    ADD CONSTRAINT chk_encargadopremios_salario CHECK (Salario > 0);

ALTER TABLE EncargadoPremios
    ADD CONSTRAINT chk_encargadopremios_horario CHECK (Horario IN ('7 a.m. - 3 p.m.','3 p.m. - 11 p.m.'));

ALTER TABLE EncargadoPremios
    ADD CONSTRAINT chk_encargadopremios_fechacontr_2 CHECK (FechaContr > FechaNac);

ALTER TABLE TeléfonoEncargadoPremios
    ADD CONSTRAINT chk_teléfonoencargadopremios_rfcencargado CHECK (RFCEncargado ~ '^[A-ZÑ&]{4}[0-9]{6}[A-Z0-9]{3}$');

ALTER TABLE TeléfonoEncargadoPremios
    ADD CONSTRAINT chk_teléfonoencargadopremios_teléfono CHECK (Teléfono ~ '^[0-9]{10}$');

ALTER TABLE CorreoEncargadoPremios
    ADD CONSTRAINT chk_correoencargadopremios_rfcencargado CHECK (RFCEncargado ~ '^[A-ZÑ&]{4}[0-9]{6}[A-Z0-9]{3}$');

ALTER TABLE CorreoEncargadoPremios
    ADD CONSTRAINT chk_correoencargadopremios_correo CHECK (Correo ~ '^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$');

ALTER TABLE CorreoEncargadoPremios
    ADD CONSTRAINT chk_correoencargadopremios_correo_2 CHECK (length(trim(Correo)) > 0);

ALTER TABLE Cajero
    ADD CONSTRAINT chk_cajero_rfccajero CHECK (RFCCajero ~ '^[A-ZÑ&]{4}[0-9]{6}[A-Z0-9]{3}$');

ALTER TABLE Cajero
    ADD CONSTRAINT chk_cajero_curp CHECK (CURP ~ '^[A-Z]{4}[0-9]{6}[HMN][A-Z]{5}[A-Z0-9][0-9]$');

ALTER TABLE Cajero
    ADD CONSTRAINT chk_cajero_nombre CHECK (length(trim(Nombre)) > 0);

ALTER TABLE Cajero
    ADD CONSTRAINT chk_cajero_apellidop CHECK (length(trim(ApellidoP)) > 0);

ALTER TABLE Cajero
    ADD CONSTRAINT chk_cajero_apellidom CHECK (length(trim(ApellidoM)) > 0);

ALTER TABLE Cajero
    ADD CONSTRAINT chk_cajero_fechanac CHECK (FechaNac < CURRENT_DATE);

ALTER TABLE Cajero
    ADD CONSTRAINT chk_cajero_fechacontr CHECK (FechaContr <= CURRENT_DATE);

ALTER TABLE Cajero
    ADD CONSTRAINT chk_cajero_salario CHECK (Salario > 0);

ALTER TABLE Cajero
    ADD CONSTRAINT chk_cajero_horario CHECK (Horario IN ('7 a.m. - 3 p.m.','3 p.m. - 11 p.m.'));

ALTER TABLE Cajero
    ADD CONSTRAINT chk_cajero_fechacontr_2 CHECK (FechaContr > FechaNac);

ALTER TABLE TeléfonoCajero
    ADD CONSTRAINT chk_teléfonocajero_rfccajero CHECK (RFCCajero ~ '^[A-ZÑ&]{4}[0-9]{6}[A-Z0-9]{3}$');

ALTER TABLE TeléfonoCajero
    ADD CONSTRAINT chk_teléfonocajero_teléfono CHECK (Teléfono ~ '^[0-9]{10}$');

ALTER TABLE CorreoCajero
    ADD CONSTRAINT chk_correocajero_rfccajero CHECK (RFCCajero ~ '^[A-ZÑ&]{4}[0-9]{6}[A-Z0-9]{3}$');

ALTER TABLE CorreoCajero
    ADD CONSTRAINT chk_correocajero_correo CHECK (Correo ~ '^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$');

ALTER TABLE CorreoCajero
    ADD CONSTRAINT chk_correocajero_correo_2 CHECK (length(trim(Correo)) > 0);

ALTER TABLE Gerente
    ADD CONSTRAINT chk_gerente_rfcgerente CHECK (RFCGerente ~ '^[A-ZÑ&]{4}[0-9]{6}[A-Z0-9]{3}$');

ALTER TABLE Gerente
    ADD CONSTRAINT chk_gerente_curp CHECK (CURP ~ '^[A-Z]{4}[0-9]{6}[HMN][A-Z]{5}[A-Z0-9][0-9]$');

ALTER TABLE Gerente
    ADD CONSTRAINT chk_gerente_nombre CHECK (length(trim(Nombre)) > 0);

ALTER TABLE Gerente
    ADD CONSTRAINT chk_gerente_apellidop CHECK (length(trim(ApellidoP)) > 0);

ALTER TABLE Gerente
    ADD CONSTRAINT chk_gerente_apellidom CHECK (length(trim(ApellidoM)) > 0);

ALTER TABLE Gerente
    ADD CONSTRAINT chk_gerente_fechanac CHECK (FechaNac < CURRENT_DATE);

ALTER TABLE Gerente
    ADD CONSTRAINT chk_gerente_fechacontr CHECK (FechaContr <= CURRENT_DATE);

ALTER TABLE Gerente
    ADD CONSTRAINT chk_gerente_salario CHECK (Salario > 0);

ALTER TABLE Gerente
    ADD CONSTRAINT chk_gerente_cédulaprof CHECK (CédulaProf ~ '^[0-9]{7,10}$');

ALTER TABLE Gerente
    ADD CONSTRAINT chk_gerente_cédulaprof_2 CHECK (length(trim(CédulaProf)) > 0);

ALTER TABLE Gerente
    ADD CONSTRAINT chk_gerente_fechacontr_2 CHECK (FechaContr > FechaNac);

ALTER TABLE TeléfonoGerente
    ADD CONSTRAINT chk_teléfonogerente_rfcgerente CHECK (RFCGerente ~ '^[A-ZÑ&]{4}[0-9]{6}[A-Z0-9]{3}$');

ALTER TABLE TeléfonoGerente
    ADD CONSTRAINT chk_teléfonogerente_teléfono CHECK (Teléfono ~ '^[0-9]{10}$');

ALTER TABLE CorreoGerente
    ADD CONSTRAINT chk_correogerente_rfcgerente CHECK (RFCGerente ~ '^[A-ZÑ&]{4}[0-9]{6}[A-Z0-9]{3}$');

ALTER TABLE CorreoGerente
    ADD CONSTRAINT chk_correogerente_correo CHECK (Correo ~ '^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$');

ALTER TABLE CorreoGerente
    ADD CONSTRAINT chk_correogerente_correo_2 CHECK (length(trim(Correo)) > 0);

ALTER TABLE Técnico
    ADD CONSTRAINT chk_técnico_rfctécnico CHECK (RFCTécnico ~ '^[A-ZÑ&]{4}[0-9]{6}[A-Z0-9]{3}$');

ALTER TABLE Técnico
    ADD CONSTRAINT chk_técnico_curp CHECK (CURP ~ '^[A-Z]{4}[0-9]{6}[HMN][A-Z]{5}[A-Z0-9][0-9]$');

ALTER TABLE Técnico
    ADD CONSTRAINT chk_técnico_nombre CHECK (length(trim(Nombre)) > 0);

ALTER TABLE Técnico
    ADD CONSTRAINT chk_técnico_apellidop CHECK (length(trim(ApellidoP)) > 0);

ALTER TABLE Técnico
    ADD CONSTRAINT chk_técnico_apellidom CHECK (length(trim(ApellidoM)) > 0);

ALTER TABLE Técnico
    ADD CONSTRAINT chk_técnico_fechanac CHECK (FechaNac < CURRENT_DATE);

ALTER TABLE Técnico
    ADD CONSTRAINT chk_técnico_fechacontr CHECK (FechaContr <= CURRENT_DATE);

ALTER TABLE Técnico
    ADD CONSTRAINT chk_técnico_salario CHECK (Salario > 0);

ALTER TABLE Técnico
    ADD CONSTRAINT chk_técnico_especialidad CHECK (length(trim(Especialidad)) > 0);

ALTER TABLE Técnico
    ADD CONSTRAINT chk_técnico_fechacontr_2 CHECK (FechaContr > FechaNac);

ALTER TABLE TeléfonoTécnico
    ADD CONSTRAINT chk_teléfonotécnico_rfctécnico CHECK (RFCTécnico ~ '^[A-ZÑ&]{4}[0-9]{6}[A-Z0-9]{3}$');

ALTER TABLE TeléfonoTécnico
    ADD CONSTRAINT chk_teléfonotécnico_teléfono CHECK (Teléfono ~ '^[0-9]{10}$');

ALTER TABLE CorreoTécnico
    ADD CONSTRAINT chk_correotécnico_rfctécnico CHECK (RFCTécnico ~ '^[A-ZÑ&]{4}[0-9]{6}[A-Z0-9]{3}$');

ALTER TABLE CorreoTécnico
    ADD CONSTRAINT chk_correotécnico_correo CHECK (Correo ~ '^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$');

ALTER TABLE CorreoTécnico
    ADD CONSTRAINT chk_correotécnico_correo_2 CHECK (length(trim(Correo)) > 0);

ALTER TABLE CertificaciónTécnico
    ADD CONSTRAINT chk_certificacióntécnico_rfctécnico CHECK (RFCTécnico ~ '^[A-ZÑ&]{4}[0-9]{6}[A-Z0-9]{3}$');

ALTER TABLE CertificaciónTécnico
    ADD CONSTRAINT chk_certificacióntécnico_certificación CHECK (length(trim(Certificación)) > 0);

ALTER TABLE Disponer
    ADD CONSTRAINT chk_disponer_cantidad CHECK (Cantidad >= 0);

ALTER TABLE Tarjeta
    ADD CONSTRAINT chk_tarjeta_idtarjeta CHECK (IdTarjeta > 0);

ALTER TABLE Tarjeta
    ADD CONSTRAINT chk_tarjeta_puntos CHECK (Puntos >= 0);

ALTER TABLE Tarjeta
    ADD CONSTRAINT chk_tarjeta_saldo CHECK (Saldo >= 0);

-- Recargas y costos de juegos son múltiplos de 10
ALTER TABLE Tarjeta
    ADD CONSTRAINT chk_tarjeta_saldo_2 CHECK (Saldo % 10 = 0);

ALTER TABLE Tarjeta
    ADD CONSTRAINT chk_tarjeta_estado CHECK (Estado IN ('Activa','Inactiva'));

ALTER TABLE Recarga
    ADD CONSTRAINT chk_recarga_fecha CHECK (Fecha <= CURRENT_DATE);

ALTER TABLE Recarga
    ADD CONSTRAINT chk_recarga_monto CHECK (Monto > 0);

ALTER TABLE Recarga
    ADD CONSTRAINT chk_recarga_monto_2 CHECK (Monto % 10 = 0);

ALTER TABLE Recarga
    ADD CONSTRAINT chk_recarga_metododepago CHECK (MetodoDePago IN ('Efectivo','Tarjeta de crédito o débito','Paypal'));

ALTER TABLE Recarga
    ADD CONSTRAINT chk_recarga_metododepago_2 CHECK (length(trim(MetodoDePago)) > 0);

ALTER TABLE Canje
    ADD CONSTRAINT chk_canje_fecha CHECK (Fecha <= CURRENT_DATE);

ALTER TABLE Canje
    ADD CONSTRAINT chk_canje_cantidadpremios CHECK (CantidadPremios > 0);

ALTER TABLE Canje
    ADD CONSTRAINT chk_canje_puntosutilizados CHECK (PuntosUtilizados >= 20);

ALTER TABLE Obtener
    ADD CONSTRAINT chk_obtener_fecha CHECK (Fecha <= CURRENT_DATE);

ALTER TABLE Máquina
    ADD CONSTRAINT chk_máquina_idmáquina CHECK (IdMáquina > 0);

ALTER TABLE Máquina
    ADD CONSTRAINT chk_máquina_estado CHECK (Estado IN ('Activo','Mantenimiento','Fuera de servicio'));

ALTER TABLE Máquina
    ADD CONSTRAINT chk_máquina_estado_2 CHECK (length(trim(Estado)) > 0);

ALTER TABLE Partida
    ADD CONSTRAINT chk_partida_fecha CHECK (Fecha <= CURRENT_DATE);

ALTER TABLE Partida
    ADD CONSTRAINT chk_partida_puntosganados CHECK (PuntosGanados >= 0);

ALTER TABLE Partida
    ADD CONSTRAINT chk_partida_puntaje CHECK (Puntaje >= 0);

ALTER TABLE Mantenimiento
    ADD CONSTRAINT chk_mantenimiento_tipo CHECK (length(trim(Tipo)) > 0);

ALTER TABLE Mantenimiento
    ADD CONSTRAINT chk_mantenimiento_fecha CHECK (Fecha <= CURRENT_DATE);

ALTER TABLE Mantenimiento
    ADD CONSTRAINT chk_mantenimiento_rfctécnico CHECK (RFCTécnico ~ '^[A-ZÑ&]{4}[0-9]{6}[A-Z0-9]{3}$');

ALTER TABLE Mantenimiento
    ADD CONSTRAINT chk_mantenimiento_descripción CHECK (length(trim(Descripción)) > 0);


-- Llaves foráneas
-- ON DELETE CASCADE solo en atributos multivaluados (horarios, teléfonos, correos, certificaciones)
ALTER TABLE HorarioSucursal
    ADD CONSTRAINT fk_horariosucursal_sucursal FOREIGN KEY (IdSucursal)
    REFERENCES Sucursal (IdSucursal)
    ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE TeléfonoCliente
    ADD CONSTRAINT fk_teléfonocliente_cliente FOREIGN KEY (IdCliente)
    REFERENCES Cliente (IdCliente)
    ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE CorreoCliente
    ADD CONSTRAINT fk_correocliente_cliente FOREIGN KEY (IdCliente)
    REFERENCES Cliente (IdCliente)
    ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE EncargadoPremios
    ADD CONSTRAINT fk_encargadopremios_sucursal FOREIGN KEY (IdSucursal)
    REFERENCES Sucursal (IdSucursal)
    ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE TeléfonoEncargadoPremios
    ADD CONSTRAINT fk_teléfonoencargadopremios_encargadopremios FOREIGN KEY (RFCEncargado)
    REFERENCES EncargadoPremios (RFCEncargado)
    ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE CorreoEncargadoPremios
    ADD CONSTRAINT fk_correoencargadopremios_encargadopremios FOREIGN KEY (RFCEncargado)
    REFERENCES EncargadoPremios (RFCEncargado)
    ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE Cajero
    ADD CONSTRAINT fk_cajero_sucursal FOREIGN KEY (IdSucursal)
    REFERENCES Sucursal (IdSucursal)
    ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE TeléfonoCajero
    ADD CONSTRAINT fk_teléfonocajero_cajero FOREIGN KEY (RFCCajero)
    REFERENCES Cajero (RFCCajero)
    ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE CorreoCajero
    ADD CONSTRAINT fk_correocajero_cajero FOREIGN KEY (RFCCajero)
    REFERENCES Cajero (RFCCajero)
    ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE Gerente
    ADD CONSTRAINT fk_gerente_sucursal FOREIGN KEY (IdSucursal)
    REFERENCES Sucursal (IdSucursal)
    ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE TeléfonoGerente
    ADD CONSTRAINT fk_teléfonogerente_gerente FOREIGN KEY (RFCGerente)
    REFERENCES Gerente (RFCGerente)
    ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE CorreoGerente
    ADD CONSTRAINT fk_correogerente_gerente FOREIGN KEY (RFCGerente)
    REFERENCES Gerente (RFCGerente)
    ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE Técnico
    ADD CONSTRAINT fk_técnico_sucursal FOREIGN KEY (IdSucursal)
    REFERENCES Sucursal (IdSucursal)
    ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE TeléfonoTécnico
    ADD CONSTRAINT fk_teléfonotécnico_técnico FOREIGN KEY (RFCTécnico)
    REFERENCES Técnico (RFCTécnico)
    ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE CorreoTécnico
    ADD CONSTRAINT fk_correotécnico_técnico FOREIGN KEY (RFCTécnico)
    REFERENCES Técnico (RFCTécnico)
    ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE CertificaciónTécnico
    ADD CONSTRAINT fk_certificacióntécnico_técnico FOREIGN KEY (RFCTécnico)
    REFERENCES Técnico (RFCTécnico)
    ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE Disponer
    ADD CONSTRAINT fk_disponer_premio FOREIGN KEY (IdPremio)
    REFERENCES Premio (IdPremio)
    ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE Disponer
    ADD CONSTRAINT fk_disponer_sucursal FOREIGN KEY (IdSucursal)
    REFERENCES Sucursal (IdSucursal)
    ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE Tarjeta
    ADD CONSTRAINT fk_tarjeta_cliente FOREIGN KEY (IdCliente)
    REFERENCES Cliente (IdCliente)
    ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE Recarga
    ADD CONSTRAINT fk_recarga_tarjeta FOREIGN KEY (IdTarjeta)
    REFERENCES Tarjeta (IdTarjeta)
    ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE Recarga
    ADD CONSTRAINT fk_recarga_sucursal FOREIGN KEY (IdSucursal)
    REFERENCES Sucursal (IdSucursal)
    ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE Canje
    ADD CONSTRAINT fk_canje_cliente FOREIGN KEY (IdCliente)
    REFERENCES Cliente (IdCliente)
    ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE Canje
    ADD CONSTRAINT fk_canje_sucursal FOREIGN KEY (IdSucursal)
    REFERENCES Sucursal (IdSucursal)
    ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE Obtener
    ADD CONSTRAINT fk_obtener_premio FOREIGN KEY (IdPremio)
    REFERENCES Premio (IdPremio)
    ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE Obtener
    ADD CONSTRAINT fk_obtener_canje FOREIGN KEY (IdCliente, Fecha, Hora)
    REFERENCES Canje (IdCliente, Fecha, Hora)
    ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE Máquina
    ADD CONSTRAINT fk_máquina_sucursal FOREIGN KEY (IdSucursal)
    REFERENCES Sucursal (IdSucursal)
    ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE Máquina
    ADD CONSTRAINT fk_máquina_juego FOREIGN KEY (IdJuego)
    REFERENCES Juego (IdJuego)
    ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE Partida
    ADD CONSTRAINT fk_partida_tarjeta FOREIGN KEY (IdTarjeta)
    REFERENCES Tarjeta (IdTarjeta)
    ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE Partida
    ADD CONSTRAINT fk_partida_máquina FOREIGN KEY (IdMáquina)
    REFERENCES Máquina (IdMáquina)
    ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE Mantenimiento
    ADD CONSTRAINT fk_mantenimiento_máquina FOREIGN KEY (IdMáquina)
    REFERENCES Máquina (IdMáquina)
    ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE Mantenimiento
    ADD CONSTRAINT fk_mantenimiento_técnico FOREIGN KEY (RFCTécnico)
    REFERENCES Técnico (RFCTécnico)
    ON UPDATE CASCADE ON DELETE RESTRICT;


-- Comentarios de tablas
COMMENT ON TABLE Sucursal IS 'Tabla que contiene las sucursales';
COMMENT ON TABLE HorarioSucursal IS 'Tabla que contiene los horarios de las sucursales';
COMMENT ON TABLE Cliente IS 'Tabla que contiene a los clientes';
COMMENT ON TABLE TeléfonoCliente IS 'Tabla que contiene los teléfonos de los clientes';
COMMENT ON TABLE CorreoCliente IS 'Tabla que contiene los correos de los clientes';
COMMENT ON TABLE Premio IS 'Tabla que contiene los premios que se pueden canjear';
COMMENT ON TABLE Juego IS 'Tabla que contiene los juegos';
COMMENT ON TABLE EncargadoPremios IS 'Tabla que contiene a los encargados de premios';
COMMENT ON TABLE TeléfonoEncargadoPremios IS 'Tabla que contiene los teléfonos de los encargados de premios';
COMMENT ON TABLE CorreoEncargadoPremios IS 'Tabla que contiene los correos de los encargados de premios';
COMMENT ON TABLE Cajero IS 'Tabla que contiene a los cajeros';
COMMENT ON TABLE TeléfonoCajero IS 'Tabla que contiene los teléfonos de los cajeros';
COMMENT ON TABLE CorreoCajero IS 'Tabla que contiene los correos de los cajeros';
COMMENT ON TABLE Gerente IS 'Tabla que contiene a los gerentes';
COMMENT ON TABLE TeléfonoGerente IS 'Tabla que contiene los teléfonos de los gerentes';
COMMENT ON TABLE CorreoGerente IS 'Tabla que contiene los correos de los gerentes';
COMMENT ON TABLE Técnico IS 'Tabla que contiene a los técnicos';
COMMENT ON TABLE TeléfonoTécnico IS 'Tabla que contiene los teléfonos de los técnicos';
COMMENT ON TABLE CorreoTécnico IS 'Tabla que contiene los correos de los técnicos';
COMMENT ON TABLE CertificaciónTécnico IS 'Tabla que contiene las certificaciones de los técnicos';
COMMENT ON TABLE Disponer IS 'Tabla que contiene los premios que hay en cada sucursal';
COMMENT ON TABLE Tarjeta IS 'Tabla que contiene las tarjetas de los clientes';
COMMENT ON TABLE Recarga IS 'Tabla que contiene las recargas de las tarjetas';
COMMENT ON TABLE Canje IS 'Tabla que contiene los canjes de puntos que hacen los clientes';
COMMENT ON TABLE Obtener IS 'Tabla que contiene los premios que se obtienen en cada canje';
COMMENT ON TABLE Máquina IS 'Tabla que contiene las máquinas de las sucursales';
COMMENT ON TABLE Partida IS 'Tabla que contiene las partidas que se juegan con las tarjetas';
COMMENT ON TABLE Mantenimiento IS 'Tabla que contiene los mantenimientos que se le hacen a las máquinas';

-- Comentarios de columnas
COMMENT ON COLUMN Sucursal.IdSucursal IS 'Identificador de la sucursal';
COMMENT ON COLUMN Sucursal.Nombre IS 'Nombre de la sucursal';
COMMENT ON COLUMN Sucursal.Teléfono IS 'Teléfono de la sucursal';
COMMENT ON COLUMN Sucursal.Estado IS 'Estado donde está la sucursal';
COMMENT ON COLUMN Sucursal.NumInt IS 'Número interior de la sucursal';
COMMENT ON COLUMN Sucursal.Calle IS 'Calle de la sucursal';
COMMENT ON COLUMN Sucursal.NumExt IS 'Número exterior de la sucursal';
COMMENT ON COLUMN Sucursal.Colonia IS 'Colonia de la sucursal';
COMMENT ON COLUMN HorarioSucursal.IdSucursal IS 'Sucursal a la que pertenece el horario';
COMMENT ON COLUMN HorarioSucursal.Horario IS 'Horario de la sucursal';
COMMENT ON COLUMN Cliente.IdCliente IS 'Identificador del cliente';
COMMENT ON COLUMN Cliente.Nombre IS 'Nombre del cliente';
COMMENT ON COLUMN Cliente.ApellidoM IS 'Apellido materno del cliente';
COMMENT ON COLUMN Cliente.ApellidoP IS 'Apellido paterno del cliente';
COMMENT ON COLUMN Cliente.FechaNac IS 'Fecha de nacimiento del cliente';
COMMENT ON COLUMN Cliente.Sexo IS 'Sexo del cliente (F, M o N)';
COMMENT ON COLUMN TeléfonoCliente.IdCliente IS 'Cliente al que pertenece';
COMMENT ON COLUMN TeléfonoCliente.Teléfono IS 'Teléfono del cliente';
COMMENT ON COLUMN CorreoCliente.IdCliente IS 'Cliente al que pertenece';
COMMENT ON COLUMN CorreoCliente.Correo IS 'Correo del cliente';
COMMENT ON COLUMN Premio.IdPremio IS 'Identificador del premio';
COMMENT ON COLUMN Premio.Nombre IS 'Nombre del premio';
COMMENT ON COLUMN Premio.ValorAprox IS 'Valor aproximado del premio';
COMMENT ON COLUMN Premio.Categoría IS 'Categoría del premio (Bajo, Medio o Grande)';
COMMENT ON COLUMN Premio.PuntosNec IS 'Puntos necesarios para canjear el premio';
COMMENT ON COLUMN Premio.RangoEdad IS 'Rango de edad al que va dirigido el premio';
COMMENT ON COLUMN Juego.IdJuego IS 'Identificador del juego';
COMMENT ON COLUMN Juego.Nombre IS 'Nombre del juego';
COMMENT ON COLUMN Juego.Tipo IS 'Tipo de juego (Destreza, Velocidad, Disparos o Ritmo)';
COMMENT ON COLUMN Juego.Costo IS 'Costo del juego';
COMMENT ON COLUMN EncargadoPremios.RFCEncargado IS 'RFC del encargado';
COMMENT ON COLUMN EncargadoPremios.IdSucursal IS 'Sucursal donde trabaja el encargado';
COMMENT ON COLUMN EncargadoPremios.CURP IS 'CURP del encargado';
COMMENT ON COLUMN EncargadoPremios.Nombre IS 'Nombre del encargado';
COMMENT ON COLUMN EncargadoPremios.ApellidoP IS 'Apellido paterno del encargado';
COMMENT ON COLUMN EncargadoPremios.ApellidoM IS 'Apellido materno del encargado';
COMMENT ON COLUMN EncargadoPremios.FechaNac IS 'Fecha de nacimiento del encargado';
COMMENT ON COLUMN EncargadoPremios.FechaContr IS 'Fecha de contratación del encargado';
COMMENT ON COLUMN EncargadoPremios.Salario IS 'Salario del encargado';
COMMENT ON COLUMN EncargadoPremios.Horario IS 'Horario del encargado';
COMMENT ON COLUMN TeléfonoEncargadoPremios.RFCEncargado IS 'Encargado al que pertenece';
COMMENT ON COLUMN TeléfonoEncargadoPremios.Teléfono IS 'Teléfono del encargado';
COMMENT ON COLUMN CorreoEncargadoPremios.RFCEncargado IS 'Encargado al que pertenece';
COMMENT ON COLUMN CorreoEncargadoPremios.Correo IS 'Correo del encargado';
COMMENT ON COLUMN Cajero.RFCCajero IS 'RFC del cajero';
COMMENT ON COLUMN Cajero.IdSucursal IS 'Sucursal donde trabaja el cajero';
COMMENT ON COLUMN Cajero.CURP IS 'CURP del cajero';
COMMENT ON COLUMN Cajero.Nombre IS 'Nombre del cajero';
COMMENT ON COLUMN Cajero.ApellidoP IS 'Apellido paterno del cajero';
COMMENT ON COLUMN Cajero.ApellidoM IS 'Apellido materno del cajero';
COMMENT ON COLUMN Cajero.FechaNac IS 'Fecha de nacimiento del cajero';
COMMENT ON COLUMN Cajero.FechaContr IS 'Fecha de contratación del cajero';
COMMENT ON COLUMN Cajero.Salario IS 'Salario del cajero';
COMMENT ON COLUMN Cajero.Horario IS 'Horario del cajero';
COMMENT ON COLUMN TeléfonoCajero.RFCCajero IS 'Cajero al que pertenece';
COMMENT ON COLUMN TeléfonoCajero.Teléfono IS 'Teléfono del cajero';
COMMENT ON COLUMN CorreoCajero.RFCCajero IS 'Cajero al que pertenece';
COMMENT ON COLUMN CorreoCajero.Correo IS 'Correo del cajero';
COMMENT ON COLUMN Gerente.RFCGerente IS 'RFC del gerente';
COMMENT ON COLUMN Gerente.IdSucursal IS 'Sucursal donde trabaja el gerente';
COMMENT ON COLUMN Gerente.CURP IS 'CURP del gerente';
COMMENT ON COLUMN Gerente.Nombre IS 'Nombre del gerente';
COMMENT ON COLUMN Gerente.ApellidoP IS 'Apellido paterno del gerente';
COMMENT ON COLUMN Gerente.ApellidoM IS 'Apellido materno del gerente';
COMMENT ON COLUMN Gerente.FechaNac IS 'Fecha de nacimiento del gerente';
COMMENT ON COLUMN Gerente.FechaContr IS 'Fecha de contratación del gerente';
COMMENT ON COLUMN Gerente.Salario IS 'Salario del gerente';
COMMENT ON COLUMN Gerente.CédulaProf IS 'Cédula profesional del gerente';
COMMENT ON COLUMN TeléfonoGerente.RFCGerente IS 'Gerente al que pertenece';
COMMENT ON COLUMN TeléfonoGerente.Teléfono IS 'Teléfono del gerente';
COMMENT ON COLUMN CorreoGerente.RFCGerente IS 'Gerente al que pertenece';
COMMENT ON COLUMN CorreoGerente.Correo IS 'Correo del gerente';
COMMENT ON COLUMN Técnico.RFCTécnico IS 'RFC del técnico';
COMMENT ON COLUMN Técnico.IdSucursal IS 'Sucursal donde trabaja el técnico';
COMMENT ON COLUMN Técnico.CURP IS 'CURP del técnico';
COMMENT ON COLUMN Técnico.Nombre IS 'Nombre del técnico';
COMMENT ON COLUMN Técnico.ApellidoP IS 'Apellido paterno del técnico';
COMMENT ON COLUMN Técnico.ApellidoM IS 'Apellido materno del técnico';
COMMENT ON COLUMN Técnico.FechaNac IS 'Fecha de nacimiento del técnico';
COMMENT ON COLUMN Técnico.FechaContr IS 'Fecha de contratación del técnico';
COMMENT ON COLUMN Técnico.Salario IS 'Salario del técnico';
COMMENT ON COLUMN Técnico.Especialidad IS 'Especialidad del técnico';
COMMENT ON COLUMN TeléfonoTécnico.RFCTécnico IS 'Técnico al que pertenece';
COMMENT ON COLUMN TeléfonoTécnico.Teléfono IS 'Teléfono del técnico';
COMMENT ON COLUMN CorreoTécnico.RFCTécnico IS 'Técnico al que pertenece';
COMMENT ON COLUMN CorreoTécnico.Correo IS 'Correo del técnico';
COMMENT ON COLUMN CertificaciónTécnico.RFCTécnico IS 'Técnico al que pertenece';
COMMENT ON COLUMN CertificaciónTécnico.Certificación IS 'Certificación del técnico';
COMMENT ON COLUMN Disponer.IdPremio IS 'Premio que hay en la sucursal';
COMMENT ON COLUMN Disponer.IdSucursal IS 'Sucursal donde está el premio';
COMMENT ON COLUMN Disponer.Cantidad IS 'Cantidad de premios disponibles';
COMMENT ON COLUMN Tarjeta.IdTarjeta IS 'Identificador de la tarjeta';
COMMENT ON COLUMN Tarjeta.IdCliente IS 'Cliente dueño de la tarjeta';
COMMENT ON COLUMN Tarjeta.Puntos IS 'Puntos de la tarjeta';
COMMENT ON COLUMN Tarjeta.Saldo IS 'Saldo de la tarjeta';
COMMENT ON COLUMN Tarjeta.Estado IS 'Estado de la tarjeta (Activa o Inactiva)';
COMMENT ON COLUMN Recarga.IdTarjeta IS 'Tarjeta que se recargó';
COMMENT ON COLUMN Recarga.Fecha IS 'Fecha de la recarga';
COMMENT ON COLUMN Recarga.Hora IS 'Hora de la recarga';
COMMENT ON COLUMN Recarga.IdSucursal IS 'Sucursal donde se hizo la recarga';
COMMENT ON COLUMN Recarga.Monto IS 'Monto de la recarga';
COMMENT ON COLUMN Recarga.MetodoDePago IS 'Método de pago de la recarga';
COMMENT ON COLUMN Canje.IdCliente IS 'Cliente que hizo el canje';
COMMENT ON COLUMN Canje.Fecha IS 'Fecha del canje';
COMMENT ON COLUMN Canje.Hora IS 'Hora del canje';
COMMENT ON COLUMN Canje.IdSucursal IS 'Sucursal donde se hizo el canje';
COMMENT ON COLUMN Canje.CantidadPremios IS 'Cantidad de premios canjeados';
COMMENT ON COLUMN Canje.PuntosUtilizados IS 'Puntos que se usaron en el canje';
COMMENT ON COLUMN Obtener.IdPremio IS 'Premio que se obtuvo';
COMMENT ON COLUMN Obtener.IdCliente IS 'Cliente que hizo el canje';
COMMENT ON COLUMN Obtener.Fecha IS 'Fecha del canje';
COMMENT ON COLUMN Obtener.Hora IS 'Hora del canje';
COMMENT ON COLUMN Máquina.IdMáquina IS 'Identificador de la máquina';
COMMENT ON COLUMN Máquina.IdSucursal IS 'Sucursal donde está la máquina';
COMMENT ON COLUMN Máquina.IdJuego IS 'Juego que tiene la máquina';
COMMENT ON COLUMN Máquina.Estado IS 'Estado de la máquina (Activo, Mantenimiento o Fuera de servicio)';
COMMENT ON COLUMN Partida.IdTarjeta IS 'Tarjeta con la que se jugó';
COMMENT ON COLUMN Partida.Fecha IS 'Fecha de la partida';
COMMENT ON COLUMN Partida.Hora IS 'Hora de la partida';
COMMENT ON COLUMN Partida.IdMáquina IS 'Máquina donde se jugó';
COMMENT ON COLUMN Partida.Puntaje IS 'Puntaje de la partida';
COMMENT ON COLUMN Partida.PuntosGanados IS 'Puntos que se ganaron en la partida';
COMMENT ON COLUMN Mantenimiento.IdMáquina IS 'Máquina a la que se le hizo el mantenimiento';
COMMENT ON COLUMN Mantenimiento.Tipo IS 'Tipo de mantenimiento';
COMMENT ON COLUMN Mantenimiento.Fecha IS 'Fecha del mantenimiento';
COMMENT ON COLUMN Mantenimiento.RFCTécnico IS 'Técnico que hizo el mantenimiento';
COMMENT ON COLUMN Mantenimiento.Descripción IS 'Descripción del mantenimiento';

-- Comentarios de llaves primarias
COMMENT ON CONSTRAINT pk_sucursal ON Sucursal IS 'La llave primaria de la tabla Sucursal';
COMMENT ON CONSTRAINT pk_horariosucursal ON HorarioSucursal IS 'La llave primaria de la tabla HorarioSucursal';
COMMENT ON CONSTRAINT pk_cliente ON Cliente IS 'La llave primaria de la tabla Cliente';
COMMENT ON CONSTRAINT pk_teléfonocliente ON TeléfonoCliente IS 'La llave primaria de la tabla TeléfonoCliente';
COMMENT ON CONSTRAINT pk_correocliente ON CorreoCliente IS 'La llave primaria de la tabla CorreoCliente';
COMMENT ON CONSTRAINT pk_premio ON Premio IS 'La llave primaria de la tabla Premio';
COMMENT ON CONSTRAINT pk_juego ON Juego IS 'La llave primaria de la tabla Juego';
COMMENT ON CONSTRAINT pk_encargadopremios ON EncargadoPremios IS 'La llave primaria de la tabla EncargadoPremios';
COMMENT ON CONSTRAINT pk_teléfonoencargadopremios ON TeléfonoEncargadoPremios IS 'La llave primaria de la tabla TeléfonoEncargadoPremios';
COMMENT ON CONSTRAINT pk_correoencargadopremios ON CorreoEncargadoPremios IS 'La llave primaria de la tabla CorreoEncargadoPremios';
COMMENT ON CONSTRAINT pk_cajero ON Cajero IS 'La llave primaria de la tabla Cajero';
COMMENT ON CONSTRAINT pk_teléfonocajero ON TeléfonoCajero IS 'La llave primaria de la tabla TeléfonoCajero';
COMMENT ON CONSTRAINT pk_correocajero ON CorreoCajero IS 'La llave primaria de la tabla CorreoCajero';
COMMENT ON CONSTRAINT pk_gerente ON Gerente IS 'La llave primaria de la tabla Gerente';
COMMENT ON CONSTRAINT pk_teléfonogerente ON TeléfonoGerente IS 'La llave primaria de la tabla TeléfonoGerente';
COMMENT ON CONSTRAINT pk_correogerente ON CorreoGerente IS 'La llave primaria de la tabla CorreoGerente';
COMMENT ON CONSTRAINT pk_técnico ON Técnico IS 'La llave primaria de la tabla Técnico';
COMMENT ON CONSTRAINT pk_teléfonotécnico ON TeléfonoTécnico IS 'La llave primaria de la tabla TeléfonoTécnico';
COMMENT ON CONSTRAINT pk_correotécnico ON CorreoTécnico IS 'La llave primaria de la tabla CorreoTécnico';
COMMENT ON CONSTRAINT pk_certificacióntécnico ON CertificaciónTécnico IS 'La llave primaria de la tabla CertificaciónTécnico';
COMMENT ON CONSTRAINT pk_disponer ON Disponer IS 'La llave primaria de la tabla Disponer';
COMMENT ON CONSTRAINT pk_tarjeta ON Tarjeta IS 'La llave primaria de la tabla Tarjeta';
COMMENT ON CONSTRAINT pk_recarga ON Recarga IS 'La llave primaria de la tabla Recarga';
COMMENT ON CONSTRAINT pk_canje ON Canje IS 'La llave primaria de la tabla Canje';
COMMENT ON CONSTRAINT pk_obtener ON Obtener IS 'La llave primaria de la tabla Obtener';
COMMENT ON CONSTRAINT pk_máquina ON Máquina IS 'La llave primaria de la tabla Máquina';
COMMENT ON CONSTRAINT pk_partida ON Partida IS 'La llave primaria de la tabla Partida';
COMMENT ON CONSTRAINT pk_mantenimiento ON Mantenimiento IS 'La llave primaria de la tabla Mantenimiento';

-- Comentarios de llaves candidatas
COMMENT ON CONSTRAINT uq_encargadopremios_curp ON EncargadoPremios IS 'Restricción unique para el atributo CURP';
COMMENT ON CONSTRAINT uq_cajero_curp ON Cajero IS 'Restricción unique para el atributo CURP';
COMMENT ON CONSTRAINT uq_gerente_curp ON Gerente IS 'Restricción unique para el atributo CURP';
COMMENT ON CONSTRAINT uq_gerente_idsucursal ON Gerente IS 'Una sucursal solo puede tener un gerente';
COMMENT ON CONSTRAINT uq_técnico_curp ON Técnico IS 'Restricción unique para el atributo CURP';
COMMENT ON CONSTRAINT uq_tarjeta_idcliente ON Tarjeta IS 'Un cliente solo puede tener una tarjeta';

-- Comentarios de restricciones de dominio
COMMENT ON CONSTRAINT chk_sucursal_idsucursal ON Sucursal IS 'El IdSucursal debe ser mayor que 0';
COMMENT ON CONSTRAINT chk_sucursal_nombre ON Sucursal IS 'Nombre no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_sucursal_teléfono ON Sucursal IS 'El teléfono debe tener 10 dígitos';
COMMENT ON CONSTRAINT chk_sucursal_estado ON Sucursal IS 'Estado no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_sucursal_calle ON Sucursal IS 'Calle no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_sucursal_numext ON Sucursal IS 'NumExt no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_sucursal_colonia ON Sucursal IS 'Colonia no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_sucursal_numint ON Sucursal IS 'NumInt no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_horariosucursal_horario ON HorarioSucursal IS 'Horario no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_cliente_idcliente ON Cliente IS 'El IdCliente debe ser mayor que 0';
COMMENT ON CONSTRAINT chk_cliente_nombre ON Cliente IS 'Nombre no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_cliente_apellidop ON Cliente IS 'ApellidoP no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_cliente_apellidom ON Cliente IS 'ApellidoM no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_cliente_fechanac ON Cliente IS 'FechaNac debe ser anterior a la fecha actual';
COMMENT ON CONSTRAINT chk_cliente_sexo ON Cliente IS 'Sexo solo puede ser: F, M, N';
COMMENT ON CONSTRAINT chk_teléfonocliente_teléfono ON TeléfonoCliente IS 'El teléfono debe tener 10 dígitos';
COMMENT ON CONSTRAINT chk_correocliente_correo ON CorreoCliente IS 'El correo debe tener un formato válido';
COMMENT ON CONSTRAINT chk_correocliente_correo_2 ON CorreoCliente IS 'Correo no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_premio_idpremio ON Premio IS 'El IdPremio debe ser mayor que 0';
COMMENT ON CONSTRAINT chk_premio_nombre ON Premio IS 'Nombre no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_premio_valoraprox ON Premio IS 'ValorAprox no puede ser negativo';
COMMENT ON CONSTRAINT chk_premio_categoria ON Premio IS 'Categoría solo puede ser: Bajo, Medio, Grande';
COMMENT ON CONSTRAINT chk_premio_categoria_2 ON Premio IS 'Categoría no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_premio_categoria_puntosnec ON Premio IS 'Los puntos necesarios deben corresponder a la categoría del premio';
COMMENT ON CONSTRAINT chk_premio_puntosnec ON Premio IS 'PuntosNec debe ser mayor o igual a 20';
COMMENT ON CONSTRAINT chk_premio_rangoedad ON Premio IS 'RangoEdad solo puede ser: 3-12 Infantil, 3-17 Juvenil, 18+ Adulto';
COMMENT ON CONSTRAINT chk_premio_rangoedad_2 ON Premio IS 'RangoEdad no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_juego_idjuego ON Juego IS 'El IdJuego debe ser mayor que 0';
COMMENT ON CONSTRAINT chk_juego_nombre ON Juego IS 'Nombre no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_juego_tipo ON Juego IS 'Tipo solo puede ser: Destreza, Velocidad, Disparos, Ritmo';
COMMENT ON CONSTRAINT chk_juego_tipo_2 ON Juego IS 'Tipo no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_juego_costo ON Juego IS 'Costo no puede ser negativo';
COMMENT ON CONSTRAINT chk_juego_costo_2 ON Juego IS 'Costo debe ser múltiplo de 10';
COMMENT ON CONSTRAINT chk_encargadopremios_rfcencargado ON EncargadoPremios IS 'El RFC debe tener el formato correcto';
COMMENT ON CONSTRAINT chk_encargadopremios_curp ON EncargadoPremios IS 'La CURP debe tener el formato correcto';
COMMENT ON CONSTRAINT chk_encargadopremios_nombre ON EncargadoPremios IS 'Nombre no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_encargadopremios_apellidop ON EncargadoPremios IS 'ApellidoP no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_encargadopremios_apellidom ON EncargadoPremios IS 'ApellidoM no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_encargadopremios_fechanac ON EncargadoPremios IS 'FechaNac debe ser anterior a la fecha actual';
COMMENT ON CONSTRAINT chk_encargadopremios_fechacontr ON EncargadoPremios IS 'FechaContr no puede ser una fecha futura';
COMMENT ON CONSTRAINT chk_encargadopremios_salario ON EncargadoPremios IS 'Salario debe ser mayor que 0';
COMMENT ON CONSTRAINT chk_encargadopremios_horario ON EncargadoPremios IS 'Horario solo puede ser: 7 a.m. - 3 p.m., 3 p.m. - 11 p.m.';
COMMENT ON CONSTRAINT chk_encargadopremios_fechacontr_2 ON EncargadoPremios IS 'La fecha de contratación debe ser posterior a la de nacimiento';
COMMENT ON CONSTRAINT chk_teléfonoencargadopremios_rfcencargado ON TeléfonoEncargadoPremios IS 'El RFC debe tener el formato correcto';
COMMENT ON CONSTRAINT chk_teléfonoencargadopremios_teléfono ON TeléfonoEncargadoPremios IS 'El teléfono debe tener 10 dígitos';
COMMENT ON CONSTRAINT chk_correoencargadopremios_rfcencargado ON CorreoEncargadoPremios IS 'El RFC debe tener el formato correcto';
COMMENT ON CONSTRAINT chk_correoencargadopremios_correo ON CorreoEncargadoPremios IS 'El correo debe tener un formato válido';
COMMENT ON CONSTRAINT chk_correoencargadopremios_correo_2 ON CorreoEncargadoPremios IS 'Correo no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_cajero_rfccajero ON Cajero IS 'El RFC debe tener el formato correcto';
COMMENT ON CONSTRAINT chk_cajero_curp ON Cajero IS 'La CURP debe tener el formato correcto';
COMMENT ON CONSTRAINT chk_cajero_nombre ON Cajero IS 'Nombre no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_cajero_apellidop ON Cajero IS 'ApellidoP no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_cajero_apellidom ON Cajero IS 'ApellidoM no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_cajero_fechanac ON Cajero IS 'FechaNac debe ser anterior a la fecha actual';
COMMENT ON CONSTRAINT chk_cajero_fechacontr ON Cajero IS 'FechaContr no puede ser una fecha futura';
COMMENT ON CONSTRAINT chk_cajero_salario ON Cajero IS 'Salario debe ser mayor que 0';
COMMENT ON CONSTRAINT chk_cajero_horario ON Cajero IS 'Horario solo puede ser: 7 a.m. - 3 p.m., 3 p.m. - 11 p.m.';
COMMENT ON CONSTRAINT chk_cajero_fechacontr_2 ON Cajero IS 'La fecha de contratación debe ser posterior a la de nacimiento';
COMMENT ON CONSTRAINT chk_teléfonocajero_rfccajero ON TeléfonoCajero IS 'El RFC debe tener el formato correcto';
COMMENT ON CONSTRAINT chk_teléfonocajero_teléfono ON TeléfonoCajero IS 'El teléfono debe tener 10 dígitos';
COMMENT ON CONSTRAINT chk_correocajero_rfccajero ON CorreoCajero IS 'El RFC debe tener el formato correcto';
COMMENT ON CONSTRAINT chk_correocajero_correo ON CorreoCajero IS 'El correo debe tener un formato válido';
COMMENT ON CONSTRAINT chk_correocajero_correo_2 ON CorreoCajero IS 'Correo no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_gerente_rfcgerente ON Gerente IS 'El RFC debe tener el formato correcto';
COMMENT ON CONSTRAINT chk_gerente_curp ON Gerente IS 'La CURP debe tener el formato correcto';
COMMENT ON CONSTRAINT chk_gerente_nombre ON Gerente IS 'Nombre no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_gerente_apellidop ON Gerente IS 'ApellidoP no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_gerente_apellidom ON Gerente IS 'ApellidoM no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_gerente_fechanac ON Gerente IS 'FechaNac debe ser anterior a la fecha actual';
COMMENT ON CONSTRAINT chk_gerente_fechacontr ON Gerente IS 'FechaContr no puede ser una fecha futura';
COMMENT ON CONSTRAINT chk_gerente_salario ON Gerente IS 'Salario debe ser mayor que 0';
COMMENT ON CONSTRAINT chk_gerente_cédulaprof ON Gerente IS 'La cédula profesional debe tener entre 7 y 10 dígitos';
COMMENT ON CONSTRAINT chk_gerente_cédulaprof_2 ON Gerente IS 'CédulaProf no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_gerente_fechacontr_2 ON Gerente IS 'La fecha de contratación debe ser posterior a la de nacimiento';
COMMENT ON CONSTRAINT chk_teléfonogerente_rfcgerente ON TeléfonoGerente IS 'El RFC debe tener el formato correcto';
COMMENT ON CONSTRAINT chk_teléfonogerente_teléfono ON TeléfonoGerente IS 'El teléfono debe tener 10 dígitos';
COMMENT ON CONSTRAINT chk_correogerente_rfcgerente ON CorreoGerente IS 'El RFC debe tener el formato correcto';
COMMENT ON CONSTRAINT chk_correogerente_correo ON CorreoGerente IS 'El correo debe tener un formato válido';
COMMENT ON CONSTRAINT chk_correogerente_correo_2 ON CorreoGerente IS 'Correo no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_técnico_rfctécnico ON Técnico IS 'El RFC debe tener el formato correcto';
COMMENT ON CONSTRAINT chk_técnico_curp ON Técnico IS 'La CURP debe tener el formato correcto';
COMMENT ON CONSTRAINT chk_técnico_nombre ON Técnico IS 'Nombre no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_técnico_apellidop ON Técnico IS 'ApellidoP no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_técnico_apellidom ON Técnico IS 'ApellidoM no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_técnico_fechanac ON Técnico IS 'FechaNac debe ser anterior a la fecha actual';
COMMENT ON CONSTRAINT chk_técnico_fechacontr ON Técnico IS 'FechaContr no puede ser una fecha futura';
COMMENT ON CONSTRAINT chk_técnico_salario ON Técnico IS 'Salario debe ser mayor que 0';
COMMENT ON CONSTRAINT chk_técnico_especialidad ON Técnico IS 'Especialidad no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_técnico_fechacontr_2 ON Técnico IS 'La fecha de contratación debe ser posterior a la de nacimiento';
COMMENT ON CONSTRAINT chk_teléfonotécnico_rfctécnico ON TeléfonoTécnico IS 'El RFC debe tener el formato correcto';
COMMENT ON CONSTRAINT chk_teléfonotécnico_teléfono ON TeléfonoTécnico IS 'El teléfono debe tener 10 dígitos';
COMMENT ON CONSTRAINT chk_correotécnico_rfctécnico ON CorreoTécnico IS 'El RFC debe tener el formato correcto';
COMMENT ON CONSTRAINT chk_correotécnico_correo ON CorreoTécnico IS 'El correo debe tener un formato válido';
COMMENT ON CONSTRAINT chk_correotécnico_correo_2 ON CorreoTécnico IS 'Correo no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_certificacióntécnico_rfctécnico ON CertificaciónTécnico IS 'El RFC debe tener el formato correcto';
COMMENT ON CONSTRAINT chk_certificacióntécnico_certificación ON CertificaciónTécnico IS 'Certificación no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_disponer_cantidad ON Disponer IS 'Cantidad no puede ser negativo';
COMMENT ON CONSTRAINT chk_tarjeta_idtarjeta ON Tarjeta IS 'El IdTarjeta debe ser mayor que 0';
COMMENT ON CONSTRAINT chk_tarjeta_puntos ON Tarjeta IS 'Puntos no puede ser negativo';
COMMENT ON CONSTRAINT chk_tarjeta_saldo ON Tarjeta IS 'Saldo no puede ser negativo';
COMMENT ON CONSTRAINT chk_tarjeta_saldo_2 ON Tarjeta IS 'Saldo debe ser múltiplo de 10';
COMMENT ON CONSTRAINT chk_tarjeta_estado ON Tarjeta IS 'Estado solo puede ser: Activa, Inactiva';
COMMENT ON CONSTRAINT chk_recarga_fecha ON Recarga IS 'Fecha no puede ser una fecha futura';
COMMENT ON CONSTRAINT chk_recarga_monto ON Recarga IS 'Monto debe ser mayor que 0';
COMMENT ON CONSTRAINT chk_recarga_monto_2 ON Recarga IS 'Monto debe ser múltiplo de 10';
COMMENT ON CONSTRAINT chk_recarga_metododepago ON Recarga IS 'MetodoDePago solo puede ser: Efectivo, Tarjeta de crédito o débito, Paypal';
COMMENT ON CONSTRAINT chk_recarga_metododepago_2 ON Recarga IS 'MetodoDePago no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_canje_fecha ON Canje IS 'Fecha no puede ser una fecha futura';
COMMENT ON CONSTRAINT chk_canje_cantidadpremios ON Canje IS 'CantidadPremios debe ser mayor que 0';
COMMENT ON CONSTRAINT chk_canje_puntosutilizados ON Canje IS 'PuntosUtilizados debe ser mayor o igual a 20';
COMMENT ON CONSTRAINT chk_obtener_fecha ON Obtener IS 'Fecha no puede ser una fecha futura';
COMMENT ON CONSTRAINT chk_máquina_idmáquina ON Máquina IS 'El IdMáquina debe ser mayor que 0';
COMMENT ON CONSTRAINT chk_máquina_estado ON Máquina IS 'Estado solo puede ser: Activo, Mantenimiento, Fuera de servicio';
COMMENT ON CONSTRAINT chk_máquina_estado_2 ON Máquina IS 'Estado no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_partida_fecha ON Partida IS 'Fecha no puede ser una fecha futura';
COMMENT ON CONSTRAINT chk_partida_puntosganados ON Partida IS 'PuntosGanados no puede ser negativo';
COMMENT ON CONSTRAINT chk_partida_puntaje ON Partida IS 'Puntaje no puede ser negativo';
COMMENT ON CONSTRAINT chk_mantenimiento_tipo ON Mantenimiento IS 'Tipo no puede ser la cadena vacía';
COMMENT ON CONSTRAINT chk_mantenimiento_fecha ON Mantenimiento IS 'Fecha no puede ser una fecha futura';
COMMENT ON CONSTRAINT chk_mantenimiento_rfctécnico ON Mantenimiento IS 'El RFC debe tener el formato correcto';
COMMENT ON CONSTRAINT chk_mantenimiento_descripción ON Mantenimiento IS 'Descripción no puede ser la cadena vacía';

-- Comentarios de llaves foráneas
COMMENT ON CONSTRAINT fk_horariosucursal_sucursal ON HorarioSucursal IS 'Llave foránea de IdSucursal que hace referencia a la tabla Sucursal';
COMMENT ON CONSTRAINT fk_teléfonocliente_cliente ON TeléfonoCliente IS 'Llave foránea de IdCliente que hace referencia a la tabla Cliente';
COMMENT ON CONSTRAINT fk_correocliente_cliente ON CorreoCliente IS 'Llave foránea de IdCliente que hace referencia a la tabla Cliente';
COMMENT ON CONSTRAINT fk_encargadopremios_sucursal ON EncargadoPremios IS 'Llave foránea de IdSucursal que hace referencia a la tabla Sucursal';
COMMENT ON CONSTRAINT fk_teléfonoencargadopremios_encargadopremios ON TeléfonoEncargadoPremios IS 'Llave foránea de RFCEncargado que hace referencia a la tabla EncargadoPremios';
COMMENT ON CONSTRAINT fk_correoencargadopremios_encargadopremios ON CorreoEncargadoPremios IS 'Llave foránea de RFCEncargado que hace referencia a la tabla EncargadoPremios';
COMMENT ON CONSTRAINT fk_cajero_sucursal ON Cajero IS 'Llave foránea de IdSucursal que hace referencia a la tabla Sucursal';
COMMENT ON CONSTRAINT fk_teléfonocajero_cajero ON TeléfonoCajero IS 'Llave foránea de RFCCajero que hace referencia a la tabla Cajero';
COMMENT ON CONSTRAINT fk_correocajero_cajero ON CorreoCajero IS 'Llave foránea de RFCCajero que hace referencia a la tabla Cajero';
COMMENT ON CONSTRAINT fk_gerente_sucursal ON Gerente IS 'Llave foránea de IdSucursal que hace referencia a la tabla Sucursal';
COMMENT ON CONSTRAINT fk_teléfonogerente_gerente ON TeléfonoGerente IS 'Llave foránea de RFCGerente que hace referencia a la tabla Gerente';
COMMENT ON CONSTRAINT fk_correogerente_gerente ON CorreoGerente IS 'Llave foránea de RFCGerente que hace referencia a la tabla Gerente';
COMMENT ON CONSTRAINT fk_técnico_sucursal ON Técnico IS 'Llave foránea de IdSucursal que hace referencia a la tabla Sucursal';
COMMENT ON CONSTRAINT fk_teléfonotécnico_técnico ON TeléfonoTécnico IS 'Llave foránea de RFCTécnico que hace referencia a la tabla Técnico';
COMMENT ON CONSTRAINT fk_correotécnico_técnico ON CorreoTécnico IS 'Llave foránea de RFCTécnico que hace referencia a la tabla Técnico';
COMMENT ON CONSTRAINT fk_certificacióntécnico_técnico ON CertificaciónTécnico IS 'Llave foránea de RFCTécnico que hace referencia a la tabla Técnico';
COMMENT ON CONSTRAINT fk_disponer_premio ON Disponer IS 'Llave foránea de IdPremio que hace referencia a la tabla Premio';
COMMENT ON CONSTRAINT fk_disponer_sucursal ON Disponer IS 'Llave foránea de IdSucursal que hace referencia a la tabla Sucursal';
COMMENT ON CONSTRAINT fk_tarjeta_cliente ON Tarjeta IS 'Llave foránea de IdCliente que hace referencia a la tabla Cliente';
COMMENT ON CONSTRAINT fk_recarga_tarjeta ON Recarga IS 'Llave foránea de IdTarjeta que hace referencia a la tabla Tarjeta';
COMMENT ON CONSTRAINT fk_recarga_sucursal ON Recarga IS 'Llave foránea de IdSucursal que hace referencia a la tabla Sucursal';
COMMENT ON CONSTRAINT fk_canje_cliente ON Canje IS 'Llave foránea de IdCliente que hace referencia a la tabla Cliente';
COMMENT ON CONSTRAINT fk_canje_sucursal ON Canje IS 'Llave foránea de IdSucursal que hace referencia a la tabla Sucursal';
COMMENT ON CONSTRAINT fk_obtener_premio ON Obtener IS 'Llave foránea de IdPremio que hace referencia a la tabla Premio';
COMMENT ON CONSTRAINT fk_obtener_canje ON Obtener IS 'Llave foránea de IdCliente, Fecha, Hora que hace referencia a la tabla Canje';
COMMENT ON CONSTRAINT fk_máquina_sucursal ON Máquina IS 'Llave foránea de IdSucursal que hace referencia a la tabla Sucursal';
COMMENT ON CONSTRAINT fk_máquina_juego ON Máquina IS 'Llave foránea de IdJuego que hace referencia a la tabla Juego';
COMMENT ON CONSTRAINT fk_partida_tarjeta ON Partida IS 'Llave foránea de IdTarjeta que hace referencia a la tabla Tarjeta';
COMMENT ON CONSTRAINT fk_partida_máquina ON Partida IS 'Llave foránea de IdMáquina que hace referencia a la tabla Máquina';
COMMENT ON CONSTRAINT fk_mantenimiento_máquina ON Mantenimiento IS 'Llave foránea de IdMáquina que hace referencia a la tabla Máquina';
COMMENT ON CONSTRAINT fk_mantenimiento_técnico ON Mantenimiento IS 'Llave foránea de RFCTécnico que hace referencia a la tabla Técnico';
