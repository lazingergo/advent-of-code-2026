{
    # count the occurrences of each ID
    counts[$1] = counts[$1] + 1
}

END {
    # Find the three lowest frequencies in a single pass without sorting.
    # min3 <= min2 <= min1
    
    # Initialize with NR + 1, since no frequency can exceed the total number of input lines.
    min1 = NR + 1
    mid1 = 0
    min2 = NR + 1
    mid2 = 0
    min3 = NR + 1
    mid3 = 0


    for (id in counts) {
        printf "%d: %d\n", id, counts[id]
    
        if (counts[id] < min3) {
            min1 = min2 
            mid1 = mid2
            
            min2 = min3
            mid2 = mid3

            min3 = counts[id]
            mid3 = id
        } else if (counts[id] < min2) {
            min1 = min2
            mid1 = mid2 

            min2 = counts[id]
            mid2 = id
        } else if (counts[id] < min1) {
            min1 = counts[id]
            mid1 = id
        }
    }

    printf "Result: %ld\n", mid1*mid2*mid3
}