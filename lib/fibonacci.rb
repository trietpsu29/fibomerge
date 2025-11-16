def fibs(num)
  res = [0, 1]
  i = 2
  while i < num
    res << (res[i - 1] + res[i - 2])
    i += 1
  end
  res
end

def fibs_rec(num)
  return [] if num == 0
  return [0] if num == 1
  return [0, 1] if num == 2

  res = fibs_rec(num - 1)
  res << (res[res.length - 1] + res[res.length - 2])
end
