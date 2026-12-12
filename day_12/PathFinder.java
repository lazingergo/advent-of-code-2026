import java.util.ArrayDeque;
import java.util.Arrays;
import java.util.Queue;

public class PathFinder {

    public static final int TOP = 0;
    public static final int RIGHT = 1;
    public static final int BOTTOM = 2;
    public static final int LEFT = 3;

    private static final int[][] DIRECTIONS = {
        {-1, 0},
        {0, 1},
        {1, 0},
        {0, -1}
    };

    private static int[][] getDoors(char[][] matrix) {
        int size = matrix.length;
        int middle = size / 2;

        return new int [][] {
                {0,middle},
                {middle, size-1},
                {size - 1, middle},
                {middle, 0}
        };
    }

    private static int[][] bfs (char[][] matrix, int startRow, int startCol) {
        int n = matrix.length;
        int m = matrix[0].length;

        int[][] distances = new int[n][m];

        for (int[] row : distances) {
            Arrays.fill(row, -1);
        }

        Queue<int[]> queue = new ArrayDeque<>();

        queue.add(new int[]{startRow, startCol});

        distances[startRow][startCol] = 0;

        while (!queue.isEmpty()) {
            int[] current = queue.poll();

            int row = current[0];
            int col = current[1];

            for (int[] direction : DIRECTIONS) {
                int newRow = row + direction[0];
                int newCol = col + direction[1];

                if (newRow < 0 || newRow >= n || newCol < 0 || newCol >= m) {
                    continue;
                }

                if (matrix[newRow][newCol] == '#') {
                    continue;
                }

                if (distances[newRow][newCol] != -1) {
                    continue;
                }

                distances[newRow][newCol] = distances[row][col] + 1;

                queue.add(new int[]{newRow, newCol});
            }
        }

        return distances;
    }

    public static void calculateDistances(Room room) {
        int [][] doors = getDoors(room.mundane);

        for(int i = 0 ; i < 4; i++) {
            int startRow = doors[i][0];
            int startCol = doors[i][1];

            int[][] distances = bfs(room.mundane, startRow, startCol);


            for(int j = 0; j < 4; j++) {
                int endRow = doors[j][0];
                int endCol= doors[j][1];

                room.distances[i][j] = distances[endRow][endCol];
            }
        }
    }
}
