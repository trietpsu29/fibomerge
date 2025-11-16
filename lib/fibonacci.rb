def fibs(num)
  res = [0, 1]
  i = 2
  while i < num
    res << (res[i - 1] + res[i - 2])
    i += 1
  end
  res
end
