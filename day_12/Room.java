public class Room {
    public final char name;
    public final char[][] recursive;
    public final char[][] mundane;

    public final long[][] distances = new long[4][4];

    public Room(char name, char[][] recursive, char[][] mundane) {
        this.name = name;
        this.recursive = recursive;
        this.mundane = mundane;
    }

}