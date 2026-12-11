#!/usr/bin/env bash

set -euo pipefail

{
    cat <<'EOF'
#include <stdio.h>
#include <stdlib.h>
#include <limits.h>

#define MAX_INTERVALS 1000000

typedef struct {
    long long min, max;
} Interval;

typedef enum { ADD, REFLECT } Operation;
typedef enum { ALWAYS, LESS, GREATER } Condition;

static Interval intervals[MAX_INTERVALS];
static Interval next[MAX_INTERVALS];
static size_t count = 1, nextCount;

// store a nonempty interval
static void push(Interval x) {
    if (x.min > x.max) return;

    if (nextCount == MAX_INTERVALS) {
        fprintf(stderr, "Interval capacity exceeded\n");
        exit(EXIT_FAILURE);
    }

    next[nextCount++] = x;
}

// reverse an operation on both endpoints
static Interval inverse(Interval x, Operation op, long long value) {
    if (op == ADD) {
        return (Interval){x.min - value, x.max - value};
    }

    return (Interval){value - x.max, value - x.min};
}

// restrict an interval according to the condition
static Interval restrictRange(Interval x, Condition cond, long long y, int executed) {
    if (cond == LESS) {
        if (executed && x.max >= y) x.max = y - 1;
        if (!executed && x.min < y) x.min = y;
    } else if (cond == GREATER) {
        if (executed && x.min <= y) x.min = y + 1;
        if (!executed && x.max > y) x.max = y;
    }

    return x;
}

// sort intervals by their lower endpoint
static int compare(const void *a, const void *b) {
    const Interval *x = a, *y = b;
    return (x->min > y->min) - (x->min < y->min);
}

// merge overlapping or adjacent intervals
static void merge(void) {
    qsort(next, nextCount, sizeof next[0], compare);
    count = 0;

    for (size_t i = 0; i < nextCount; i++) {
        if (count > 0 && (intervals[count - 1].max == LLONG_MAX ||
            next[i].min <= intervals[count - 1].max + 1)) {

            if (next[i].max > intervals[count - 1].max)
                intervals[count - 1].max = next[i].max;
        } else {
            intervals[count++] = next[i];
        }
    }
}

// reverse one instruction
static void step(Operation op, long long value, Condition cond, long long y) {
    nextCount = 0;

    for (size_t i = 0; i < count; i++) {
        Interval current = intervals[i];
        Interval previous = inverse(current, op, value);

        push(restrictRange(previous, cond, y, 1));

        if (cond != ALWAYS)
            push(restrictRange(current, cond, y, 0));
    }

    merge();
}

int main(void) {
    intervals[0] = (Interval){2026, 2026};
EOF

    tac input.txt | sed -E '
        s/^acc = acc \+ (-?[0-9]+)/ADD, \1/
        s/^acc = (-?[0-9]+) - acc/REFLECT, \1/
        s/ if acc < (-?[0-9]+)$/, LESS, \1/
        s/ if acc > (-?[0-9]+)$/, GREATER, \1/
        s/^((ADD|REFLECT), -?[0-9]+)$/\1, ALWAYS, 0/
        s/^((ADD|REFLECT), .*)$/    step(\1);/
    '

    cat <<'EOF'
    long long result = 0;

    for (size_t i = 0; i < count; i++)
        result += intervals[i].max - intervals[i].min + 1;

    printf("%lld\n", result);
    return 0;
}
EOF

} > part2.c
