import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.PriorityQueue;

public class RecursiveSolver {

    private record Edge(int to, long weight) {}

    private record State(int node, long distance) {}

    // calculate a unique node identifier for each door
    private static int nodeId(int row, int col, int door, int size) {
        return (row * size + col) * 4 + door;
    }

    // add an undirected weighted edge
    private static void addEdge(
            List<List<Edge>> graph,
            int from,
            int to,
            long weight
    ) {
        graph.get(from).add(new Edge(to, weight));
        graph.get(to).add(new Edge(from, weight));
    }

    // build a graph from the previous level's distance matrices
    private static List<List<Edge>> buildGraph(
            Room room,
            Map<Character, long[][]> previous
    ) {
        int size = room.recursive.length;
        int nodeCount = size * size * 4;

        List<List<Edge>> graph = new ArrayList<>();

        for (int i = 0; i < nodeCount; i++) {
            graph.add(new ArrayList<>());
        }

        for (int row = 0; row < size; row++) {
            for (int col = 0; col < size; col++) {
                char name = room.recursive[row][col];

                long[][] distances = previous.get(name);

                // connect doors within the current room
                for (int from = 0; from < 4; from++) {
                    for (int to = from + 1; to < 4; to++) {
                        if (distances[from][to] == -1) {
                            continue;
                        }

                        addEdge(
                                graph,
                                nodeId(row, col, from, size),
                                nodeId(row, col, to, size),
                                distances[from][to]
                        );
                    }
                }

                // connect the right neighbor
                if (col + 1 < size) {
                    addEdge(
                            graph,
                            nodeId(row, col, PathFinder.RIGHT, size),
                            nodeId(row, col + 1, PathFinder.LEFT, size),
                            1
                    );
                }

                // connect the bottom neighbor
                if (row + 1 < size) {
                    addEdge(
                            graph,
                            nodeId(row, col, PathFinder.BOTTOM, size),
                            nodeId(row + 1, col, PathFinder.TOP, size),
                            1
                    );
                }
            }
        }

        return graph;
    }

    // calculate shortest distances from a graph node
    private static long[] dijkstra(
            List<List<Edge>> graph,
            int start
    ) {
        long[] distances = new long[graph.size()];

        Arrays.fill(distances, Long.MAX_VALUE);

        PriorityQueue<State> queue = new PriorityQueue<>(
                Comparator.comparingLong(State::distance)
        );

        distances[start] = 0;

        queue.add(new State(start, 0));

        while (!queue.isEmpty()) {
            State current = queue.poll();

            // skip outdated queue entries
            if (current.distance() != distances[current.node()]) {
                continue;
            }

            for (Edge edge : graph.get(current.node())) {
                long newDistance = current.distance() + edge.weight();

                if (newDistance < distances[edge.to()]) {
                    distances[edge.to()] = newDistance;

                    queue.add(new State(edge.to(), newDistance));
                }
            }
        }

        return distances;
    }

    // identify the four central outer doors
    private static int[] getOuterDoors(int size) {
        int middle = size / 2;

        return new int[] {
                nodeId(0, middle, PathFinder.TOP, size),
                nodeId(middle, size - 1, PathFinder.RIGHT, size),
                nodeId(size - 1, middle, PathFinder.BOTTOM, size),
                nodeId(middle, 0, PathFinder.LEFT, size)
        };
    }

    // calculate the distance matrix of an expanded room
    public static long[][] expand(
            Room room,
            Map<Character, long[][]> previous
    ) {
        List<List<Edge>> graph = buildGraph(room, previous);

        int[] doors = getOuterDoors(room.recursive.length);

        long[][] result = new long[4][4];

        for (int i = 0; i < 4; i++) {
            long[] distances = dijkstra(graph, doors[i]);

            for (int j = 0; j < 4; j++) {
                long distance = distances[doors[j]];

                result[i][j] = distance == Long.MAX_VALUE
                        ? -1
                        : distance;
            }
        }

        return result;
    }

    // solve the workshop using bottom-up distance propagation
    public static long solve(
            Map<Character, Room> rooms,
            int expansions
    ) {
        Map<Character, long[][]> previous = new HashMap<>();

        // calculate the base distance matrices
        for (Room room : rooms.values()) {
            PathFinder.calculateDistances(room);

            previous.put(room.name, room.distances);
        }

        // calculate distance matrices for every recursive level
        for (int level = 0; level <= expansions; level++) {
            Map<Character, long[][]> next = new HashMap<>();

            for (Room room : rooms.values()) {
                next.put(
                        room.name,
                        expand(room, previous)
                );
            }

            previous = next;
        }

        return previous.get('T')[PathFinder.LEFT][PathFinder.RIGHT];
    }
}