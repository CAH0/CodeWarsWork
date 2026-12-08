CREATE FUNCTION last_node(first_node int) RETURNS int AS $$
DECLARE c int := first_node;
BEGIN
  LOOP
    IF (SELECT terminal FROM nodes WHERE id = c) THEN
      RETURN c;
    END IF;
    c := c + (SELECT step FROM nodes WHERE id = c);
  END LOOP;
END;
$$ LANGUAGE plpgsql;