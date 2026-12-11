ALTER TABLE public.compound_master
ADD COLUMN IF NOT EXISTS xyz cube;

UPDATE public.compound_master
SET xyz = cube(ARRAY[x_global, y_global, z_global])
WHERE x_global IS NOT NULL
  AND y_global IS NOT NULL
  AND z_global IS NOT NULL; 
