{
    # count the occurrences of each ID
    counts[$1] = counts[$1] + 1
}

END {
    # Find the top three frequencies in a single pass without sorting.
    # max1 <= max2 <= max3
    
    max1 = -1
    mid1 = 0
    max2 = -1
    mid2 = 0
    max3 = -1
    mid3 = 0


    for (id in counts) {
        # printf "%d: %d\n", id, counts[id]
    
        if (counts[id] > max3) {
            max1 = max2 
            mid1 = mid2
            
            max2 = max3
            mid2 = mid3

            max3 = counts[id]
            mid3 = id
        } else if (counts[id] > max2) {
            max1 = max2
            mid1 = mid2 

            max2 = counts[id]
            mid2 = id
        } else if (counts[id] > max1) {
            max1 = counts[id]
            mid1 = id
        }
    }

    printf "Result: %ld\n", mid1*mid2*mid3
}