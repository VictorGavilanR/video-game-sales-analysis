-- View: public.v_evolucion_plataformas

-- DROP VIEW public.v_evolucion_plataformas;

CREATE OR REPLACE VIEW public.v_evolucion_plataformas
 AS
 SELECT platform AS consola,
    year_of_release::integer AS anio,
    round(sum(global_sales), 2) AS ventas_anuales,
    count(name) AS cantidad_lanzamientos
   FROM vgsales
  WHERE year_of_release IS NOT NULL AND year_of_release <> 'N/A'::text
  GROUP BY platform, year_of_release
 HAVING sum(global_sales) > 0.1
  ORDER BY (year_of_release::integer);

ALTER TABLE public.v_evolucion_plataformas
    OWNER TO postgres;

