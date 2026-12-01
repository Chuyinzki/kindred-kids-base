-- Scope provider-owned records at the database boundary.
-- The previous policies granted every authenticated admin access to every
-- provider's children, attendance, and monthly sheets. The client-side
-- provider_id filters are not a security boundary.

DROP POLICY IF EXISTS "Admins can manage children" ON public.children;
DROP POLICY IF EXISTS "Admins can manage attendance" ON public.attendance;
DROP POLICY IF EXISTS "Admins can manage monthly sheets" ON public.monthly_sheets;

CREATE POLICY "Providers can manage own children"
ON public.children
FOR ALL
TO authenticated
USING (provider_id = auth.uid())
WITH CHECK (provider_id = auth.uid());

CREATE POLICY "Providers can manage own attendance"
ON public.attendance
FOR ALL
TO authenticated
USING (
  EXISTS (
    SELECT 1
    FROM public.children AS c
    WHERE c.id = attendance.child_id
      AND c.provider_id = auth.uid()
  )
)
WITH CHECK (
  EXISTS (
    SELECT 1
    FROM public.children AS c
    WHERE c.id = attendance.child_id
      AND c.provider_id = auth.uid()
  )
);

CREATE POLICY "Providers can manage own monthly sheets"
ON public.monthly_sheets
FOR ALL
TO authenticated
USING (
  EXISTS (
    SELECT 1
    FROM public.children AS c
    WHERE c.id = monthly_sheets.child_id
      AND c.provider_id = auth.uid()
  )
)
WITH CHECK (
  EXISTS (
    SELECT 1
    FROM public.children AS c
    WHERE c.id = monthly_sheets.child_id
      AND c.provider_id = auth.uid()
  )
);
