-- View: public.v_top_10_juegos

-- DROP VIEW public.v_top_10_juegos;

CREATE OR REPLACE VIEW public.v_top_10_juegos
 AS
 SELECT name AS juego,
    platform AS consola,
    round(global_sales, 2) AS ventas
   FROM vgsales
  ORDER BY global_sales DESC
 LIMIT 10;

ALTER TABLE public.v_top_10_juegos
    OWNER TO postgres;

