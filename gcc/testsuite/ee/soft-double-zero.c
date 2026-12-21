double f (double x, int h, int k)
{
  if (h < k)
    {
      if (h < 0)
	return x / 0.0;
      k -= 54;
      x *= 18014398509481984.0;
    }
  return x * k;
}
