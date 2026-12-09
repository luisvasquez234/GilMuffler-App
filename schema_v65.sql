-- v65: índices para que las búsquedas más repetidas sean rápidas (la base se
-- trabó con las consultas que la app repite cada pocos segundos).
-- Seguro de correr varias veces: if not exists.

create index if not exists idx_turnos_estado_numero on turnos (estado, numero);
create index if not exists idx_rdi_registro_id on registro_diario_items (registro_id);
create index if not exists idx_registro_diario_fecha on registro_diario (fecha);
create index if not exists idx_reportes_fecha_oculto on reportes_trabajo (fecha, oculto);
