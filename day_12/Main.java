import java.io.IOException;
import java.util.Map;

public class Main {

    public static void main(String[] args) throws IOException {
        Map<Character, Room> rooms = InputReader.readInput("input.txt");

        long result = RecursiveSolver.solve(rooms, 8);

        System.out.println("Part 1: " + result);
    }
}