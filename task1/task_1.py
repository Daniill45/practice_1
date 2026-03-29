def sum_negative_between_min_max(arr):
    if len(arr) < 2:
        return 0

    min_index = arr.index(min(arr))
    max_index = arr.index(max(arr))

    start = min(min_index, max_index)
    end = max(min_index, max_index)

    total = 0
    for i in range(start + 1, end):
        if arr[i] < 0:
            total += arr[i]

    return total
