def merge(arr, l, m, r)
  left = arr.slice(l..m)
  right = arr.slice(m + 1..r)
  i = l
  l = 0
  r = 0
  while i < arr.length && l < left.length && r < right.length
    if left[l] <= right[r]
      arr[i] = left[l]
      l += 1
    else
      arr[i] = right[r]
      r += 1
    end
    i += 1
  end
  while i < arr.length && l < left.length
    arr[i] = left[l]
    i += 1
    l += 1
  end

  while i < arr.length && r < right.length
    arr[i] = right[r]
    i += 1
    r += 1
  end
  arr
end

def merge_sort(arr, l, r)
  return if l >= r

  m = l + ((r - l) / 2)
  merge_sort(arr, l, m)
  merge_sort(arr, m + 1, r)
  merge(arr, l, m, r)
end
