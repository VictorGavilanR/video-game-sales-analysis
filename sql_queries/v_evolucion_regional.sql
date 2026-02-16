-- View: public.v_evolucion_regional

-- DROP VIEW public.v_evolucion_regional;

CREATE OR REPLACE VIEW public.v_evolucion_regional
 AS
 SELECT year_of_release::integer AS anio,
    round(sum(na_sales), 2) AS ventas_na,
    round(sum(eu_sales), 2) AS ventas_eu,
    round(sum(jp_sales), 2) AS ventas_jp
   FROM vgsales
  WHERE year_of_release IS NOT NULL AND year_of_release <> 'N/A'::text
  GROUP BY year_of_release
  ORDER BY (year_of_release::integer);

ALTER TABLE public.v_evolucion_regional
    OWNER TO postgres;

