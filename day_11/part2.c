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
    step(REFLECT, 4876, ALWAYS, 0);
    step(ADD, 848, ALWAYS, 0);
    step(REFLECT, 3679, ALWAYS, 0);
    step(ADD, -150, ALWAYS, 0);
    step(ADD, -1, GREATER, 1827);
    step(REFLECT, 4300, ALWAYS, 0);
    step(ADD, -117, ALWAYS, 0);
    step(REFLECT, 5472, ALWAYS, 0);
    step(ADD, -839, ALWAYS, 0);
    step(REFLECT, 7441, LESS, 3721);
    step(REFLECT, 8117, ALWAYS, 0);
    step(ADD, 101, ALWAYS, 0);
    step(REFLECT, 8595, GREATER, 4297);
    step(REFLECT, 9031, ALWAYS, 0);
    step(REFLECT, 9459, LESS, 4730);
    step(ADD, -800, ALWAYS, 0);
    step(REFLECT, 11023, ALWAYS, 0);
    step(ADD, 796, ALWAYS, 0);
    step(REFLECT, 9379, LESS, 4690);
    step(REFLECT, 9347, LESS, 4674);
    step(REFLECT, 9283, LESS, 4642);
    step(REFLECT, 9461, ALWAYS, 0);
    step(ADD, -149, ALWAYS, 0);
    step(REFLECT, 9116, ALWAYS, 0);
    step(ADD, -556, ALWAYS, 0);
    step(REFLECT, 8752, ALWAYS, 0);
    step(ADD, 128, LESS, 3985);
    step(ADD, -277, ALWAYS, 0);
    step(REFLECT, 7650, ALWAYS, 0);
    step(ADD, 590, ALWAYS, 0);
    step(ADD, 256, LESS, 2671);
    step(REFLECT, 6125, ALWAYS, 0);
    step(ADD, -566, ALWAYS, 0);
    step(REFLECT, 7769, ALWAYS, 0);
    step(ADD, -131, ALWAYS, 0);
    step(REFLECT, 7909, ALWAYS, 0);
    step(REFLECT, 8571, GREATER, 4285);
    step(ADD, -404, ALWAYS, 0);
    step(REFLECT, 8841, ALWAYS, 0);
    step(ADD, 444, ALWAYS, 0);
    step(REFLECT, 6854, ALWAYS, 0);
    step(ADD, -228, ALWAYS, 0);
    step(REFLECT, 7773, GREATER, 3886);
    step(REFLECT, 7932, ALWAYS, 0);
    step(ADD, 578, ALWAYS, 0);
    step(ADD, 2048, LESS, 2444);
    step(REFLECT, 4748, ALWAYS, 0);
    step(ADD, 495, ALWAYS, 0);
    step(REFLECT, 3746, ALWAYS, 0);
    step(ADD, -519, ALWAYS, 0);
    step(REFLECT, 5448, ALWAYS, 0);
    step(ADD, -4096, GREATER, 5040);
    step(ADD, -252, ALWAYS, 0);
    step(REFLECT, 9884, ALWAYS, 0);
    step(ADD, -912, ALWAYS, 0);
    step(REFLECT, 10645, ALWAYS, 0);
    step(ADD, 302, ALWAYS, 0);
    step(REFLECT, 1487, LESS, 744);
    step(REFLECT, 2400, ALWAYS, 0);
    step(ADD, 16384, LESS, -6535);
    step(ADD, -878, ALWAYS, 0);
    step(REFLECT, -11148, ALWAYS, 0);
    step(ADD, 756, ALWAYS, 0);
    step(REFLECT, 20275, GREATER, 10137);
    step(REFLECT, 85811, GREATER, 42905);
    step(ADD, 2946, GREATER, 98982);
    step(REFLECT, 82128, ALWAYS, 0);
    step(ADD, 126998, LESS, -23054);
    step(ADD, 649, ALWAYS, 0);
    step(REFLECT, -47363, ALWAYS, 0);
    step(REFLECT, 207303, GREATER, 103651);
    step(REFLECT, 717551, GREATER, 358775);
    step(ADD, -228, ALWAYS, 0);
    step(REFLECT, 718650, ALWAYS, 0);
    step(ADD, 24231, GREATER, -109830);
    step(ADD, -681, ALWAYS, 0);
    step(REFLECT, -299841, LESS, -149920);
    step(ADD, -1986768, GREATER, 843864);
    step(ADD, -374036, LESS, -52504);
    step(REFLECT, 2060357, ALWAYS, 0);
    step(ADD, 264353, GREATER, 1911637);
    step(ADD, 3311019, LESS, -760552);
    step(REFLECT, -1515423, ALWAYS, 0);
    step(ADD, 176251, GREATER, -1855986);
    step(REFLECT, -1692254, ALWAYS, 0);
    step(ADD, 196, ALWAYS, 0);
    step(REFLECT, -1692585, ALWAYS, 0);
    step(ADD, -6398364, GREATER, 2367507);
    step(REFLECT, -8167423, LESS, -4083711);
    step(ADD, -1099814, LESS, 8686485);
    step(ADD, 214, ALWAYS, 0);
    step(REFLECT, 17580231, GREATER, 8790115);
    step(REFLECT, 66876767, GREATER, 33438383);
    step(REFLECT, 66877084, ALWAYS, 0);
    step(ADD, 912, ALWAYS, 0);
    step(ADD, -97660438, GREATER, 82025184);
    step(REFLECT, 164536381, ALWAYS, 0);
    step(ADD, -1692479, LESS, 159040344);
    step(ADD, 14381519, GREATER, 32552162);
    step(ADD, 178393892, LESS, -14027784);
    step(ADD, -18, ALWAYS, 0);
    step(ADD, -355643048, GREATER, 165651464);
    step(REFLECT, 1043313351, GREATER, 521656675);
    step(REFLECT, 1043313235, ALWAYS, 0);
    step(ADD, 1417678852, LESS, -191180674);
    step(ADD, 3835449, GREATER, 616832704);
    step(ADD, -199019036, LESS, -931693726);
    step(REFLECT, -2847804359, LESS, -1421815044);
    step(ADD, 77745532, GREATER, -63249525);
    step(REFLECT, -2925549319, ALWAYS, 0);
    step(ADD, -464508777, LESS, 669044525);
    step(ADD, 12055709, GREATER, -1388850915);
    step(REFLECT, 2305211702, GREATER, 1155710948);
    step(ADD, -686, ALWAYS, 0);
    step(ADD, 843467366, GREATER, -456126560);
    step(REFLECT, 10385246283, GREATER, 5155857359);
    step(REFLECT, -7605871874, LESS, -3859701940);
    step(REFLECT, -7605872067, ALWAYS, 0);
    step(ADD, 737095554, GREATER, -18936514835);
    step(REFLECT, -8342968655, ALWAYS, 0);
    step(ADD, 2146455214, GREATER, 7335820419);
    step(REFLECT, -10489423811, ALWAYS, 0);
    step(ADD, 33042981013, LESS, -21916214327);
    step(ADD, -531934827, LESS, -49095851370);
    step(REFLECT, -43000469888, ALWAYS, 0);
    step(ADD, 10, ALWAYS, 0);
    step(ADD, 66100848243, LESS, -54754101950);
    step(REFLECT, -109101318691, ALWAYS, 0);
    step(ADD, 8383973245, GREATER, -112209742782);
    step(ADD, -7771881708, LESS, -21566400111);
    step(ADD, 9160103350, GREATER, -1064904084);
    step(ADD, -112285848659, GREATER, -917855271);
    step(ADD, 657, ALWAYS, 0);
    step(REFLECT, -1225520211, ALWAYS, 0);
    step(ADD, -35902911, LESS, 88402375735);
    step(REFLECT, -227108095154, LESS, -113708534104);
    step(ADD, -452390593437, GREATER, 112718622520);
    step(REFLECT, 225282497365, ALWAYS, 0);
    step(ADD, -176, ALWAYS, 0);
    step(ADD, -50701710327, LESS, 331294109716);
    step(ADD, 61645280891, GREATER, 143841387634);
    step(ADD, 745, ALWAYS, 0);
    step(ADD, 798341836312, LESS, -290132472928);
    step(ADD, 115562714478, GREATER, 65798573869);
    step(ADD, 1486309230260, LESS, -1095686999759);
    step(REFLECT, -5173935598560, LESS, -2599377923223);
    step(REFLECT, -5173935599063, ALWAYS, 0);
    step(ADD, 6023859602813, LESS, -5590000801747);
    step(ADD, -1147192423087, LESS, -6198097933483);
    step(ADD, 970610879040, GREATER, -1023880064029);
    step(REFLECT, -11021213658732, ALWAYS, 0);
    step(ADD, -9992467263717, GREATER, -502294772704);
    step(ADD, 1737864785335, GREATER, 7004086623839);
    step(ADD, -1225173642433, LESS, -3451281970432);
    step(ADD, 1199545747721, GREATER, -486360633959);
    step(REFLECT, -18742063898318, LESS, -9306735371203);
    step(ADD, 482, ALWAYS, 0);
    step(ADD, -31867840005089, GREATER, 6565037270817);
    step(ADD, -3372924454200, LESS, 22315518454099);
    step(ADD, 60708822311789, LESS, -22268572951945);
    step(REFLECT, 78841823086605, GREATER, 39670101286688);
    long long result = 0;

    for (size_t i = 0; i < count; i++)
        result += intervals[i].max - intervals[i].min + 1;

    printf("%lld\n", result);
    return 0;
}
