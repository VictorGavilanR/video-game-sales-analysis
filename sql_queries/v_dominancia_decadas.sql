-- View: public.v_dominancia_decadas

-- DROP VIEW public.v_dominancia_decadas;

CREATE OR REPLACE VIEW public.v_dominancia_decadas
 AS
 SELECT platform AS consola,
    floor((year_of_release::integer / 10)::double precision) * 10::double precision AS decada,
    sum(global_sales) AS ventas_totales_decada
   FROM vgsales
  WHERE year_of_release IS NOT NULL AND year_of_release <> 'N/A'::text
  GROUP BY platform, (floor((year_of_release::integer / 10)::double precision) * 10::double precision);

ALTER TABLE public.v_dominancia_decadas
    OWNER TO postgres;

