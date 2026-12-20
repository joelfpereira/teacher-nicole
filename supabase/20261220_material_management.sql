-- V1.5.3.1. Run before deploying frontend. Requires public.materials and public.lesson_materials.
-- Unassigned materials remain in the platform library with student_id NULL.
ALTER TABLE public.materials ALTER COLUMN student_id DROP NOT NULL;

-- Ensure admin can browse and manage unassigned library items under RLS.
DROP POLICY IF EXISTS "tn_admin_materials_select_1531" ON public.materials;
CREATE POLICY "tn_admin_materials_select_1531" ON public.materials FOR SELECT TO authenticated
USING (EXISTS (SELECT 1 FROM public.profiles p WHERE p.id=auth.uid() AND p.role='admin'));

CREATE OR REPLACE FUNCTION public.tn_unassign_material(p_material_id bigint, p_student_id uuid)
RETURNS void LANGUAGE plpgsql SECURITY DEFINER SET search_path = '' AS $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM public.profiles WHERE id=auth.uid() AND role='admin') THEN
    RAISE EXCEPTION 'Admin access required';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM public.materials WHERE id=p_material_id AND student_id=p_student_id) THEN
    RAISE EXCEPTION 'Material is not assigned to this student';
  END IF;
  DELETE FROM public.lesson_materials WHERE material_id=p_material_id;
  UPDATE public.materials SET student_id=NULL WHERE id=p_material_id AND student_id=p_student_id;
END $$;

CREATE OR REPLACE FUNCTION public.tn_delete_material(p_material_id bigint)
RETURNS text LANGUAGE plpgsql SECURITY DEFINER SET search_path = '' AS $$
DECLARE v_path text;
BEGIN
  IF NOT EXISTS (SELECT 1 FROM public.profiles WHERE id=auth.uid() AND role='admin') THEN
    RAISE EXCEPTION 'Admin access required';
  END IF;
  SELECT storage_path INTO v_path FROM public.materials WHERE id=p_material_id FOR UPDATE;
  IF NOT FOUND THEN RAISE EXCEPTION 'Material not found'; END IF;
  DELETE FROM public.lesson_materials WHERE material_id=p_material_id;
  DELETE FROM public.materials WHERE id=p_material_id;
  RETURN v_path;
END $$;

REVOKE ALL ON FUNCTION public.tn_unassign_material(bigint,uuid) FROM PUBLIC;
REVOKE ALL ON FUNCTION public.tn_delete_material(bigint) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.tn_unassign_material(bigint,uuid) TO authenticated;
GRANT EXECUTE ON FUNCTION public.tn_delete_material(bigint) TO authenticated;
