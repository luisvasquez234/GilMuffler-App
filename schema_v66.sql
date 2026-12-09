-- v66: poder elegir qué carro sale en la factura impresa.
-- Vacío = automático (el de la orden, o el primero del cliente), como antes.

alter table facturas add column if not exists vehiculo_id uuid references vehiculos(id) on delete set null;

notify pgrst, 'reload schema';
