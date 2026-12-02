/***** DAY 2 *****/
/* https://adventofcode.com/2026/day/2 */

/* SETUP */
/**** BOILERPLATE PUZZLE INPUT ****/
DROP TABLE IF EXISTS #puzzleInput

DECLARE @rawFile varchar(max)

/** Read the file into a string **/
SELECT @rawFile = BulkColumn
--FROM OPENROWSET(BULK 'C:\dev\aoc\2026\sql\AOC_2026_Day02_input_test.txt', SINGLE_CLOB) AS inputFile /** TEST INPUT **/
FROM OPENROWSET(BULK 'C:\dev\aoc\2026\sql\AOC_2026_Day02_input.txt', SINGLE_CLOB) AS inputFile  /** PROD INPUT **/

SELECT
      s.value+1 AS LineNumber
    , SUBSTRING(@rawFile, s.value, 1) AS LineText
    , fromPrev = 0
INTO #puzzleInput
FROM GENERATE_SERIES(1, CAST(LEN(@rawFile) AS INT)) AS s;

/** Insert starting color into the first row **/
INSERT INTO #puzzleInput (LineNumber, LineText, fromPrev)
VALUES (1, 'r', 0)

/*** Check input ***/
--SELECT * FROM #puzzleInput

/**********************************************************************/

/* PART 1 */
/** Create a translation table to find the distance from the previous color. */
DROP TABLE IF EXISTS #translationTable
CREATE TABLE #translationTable (
    CurrentColor char(1),
    PreviousColor char(1),
    Distance int
)

INSERT INTO #translationTable (CurrentColor, PreviousColor, Distance)
VALUES
      ('r', 'r', 6), ('r', 'o', 5), ('r', 'y', 4), ('r', 'g', 3), ('r', 'b', 2), ('r', 'v', 1)
    , ('o', 'r', 1), ('o', 'o', 6), ('o', 'y', 5), ('o', 'g', 4), ('o', 'b', 3), ('o', 'v', 2)
    , ('y', 'r', 2), ('y', 'o', 1), ('y', 'y', 6), ('y', 'g', 5), ('y', 'b', 4), ('y', 'v', 3)
    , ('g', 'r', 3), ('g', 'o', 2), ('g', 'y', 1), ('g', 'g', 6), ('g', 'b', 5), ('g', 'v', 4)
    , ('b', 'r', 4), ('b', 'o', 3), ('b', 'y', 2), ('b', 'g', 1), ('b','b' ,6 ), ('b','v' ,5 )
    , ('v','r' ,5 ), ('v','o' ,4 ), ('v','y' ,3 ), ('v','g' ,2 ), ('v','b' ,1 ), ('v','v' ,6 )

/** Check the translation table **/
--SELECT * FROM #translationTable

/* Update all columns based on the LineText value for that row. */
UPDATE #puzzleInput
SET fromPrev = (
    SELECT ISNULL(Distance,0)
    FROM #translationTable
    WHERE CurrentColor = LineText
        AND PreviousColor = (
            SELECT TOP 1 LineText
            FROM #puzzleInput AS p2
            WHERE p2.LineNumber = #puzzleInput.LineNumber-1
            ORDER BY LineNumber DESC
        )
)
WHERE #puzzleInput.LineNumber > 1

/** Check the input again **/
SELECT SUM(fromPrev) FROM #puzzleInput



/*
ANSWER: 3645 = That's the right answer! You are one gold star closer to collecting the present supplies.
*/

/**********************************************************************/

/* PART 2 */


/*
ANSWER: ??? = INCORRECT, TOO HIGH/LOW.
*/

/*
NOTES:
Day 1 was too easy. And no tricks. I wonder when they're gonna hit us with it.

Part 1:
Interesting. We have some translation to do here.
Pattern: roygbrv < Always start at r. Follow directions to next color. Count distance traveled.

First step is to get the directions into a table. My boilerplate changes slightly, but most stays the same.

Oh, I think this may be easy. We aren't dealing with a lot of columns, so I can just add a translation for
each letter that gives its distance to the next letter.

r -> o=1, y=2, g=3, b=4, v=5, r=6
o -> y=1, g=2, b=3, v=4, r=5, o=6
y -> g=1, b=2, v=3, r=4, o=5, y=6
g -> b=1, v=2, r=3, o=4, y=5, g=6
b -> v=1, r=2, o=3, y=4, g=5, b=6
v -> r=1, o=2, y=3, g=4, b=5, v=6

Update my temp table with the distance to the next color. Then just sum it up.

---

Nice. After doing the translation and switching logic to check previous distance instead of next distance,
I was able to sum it up.

On to Part 2.


Part 2:

Lesson Learned:

*/

/**********************************************************************/

/********************
--- Day 2: Fulminating Farmland ---
You ride the train to its first stop: a large farm surrounded by fields. The Elves explain that you're not actually here for anything the farm grows; apparently, this farm also collects thunder from passing storms. This explains the surprisingly rumbly crates being loaded onto the train.

In an attempt to distance yourself from the noise, you take a walk and explore some of the farm. After a few minutes, you come across some Elves tinkering with an interesting-looking robot.

From a brief conversation, you learn that the robot's job is to follow a long series of colorful waypoints, automatically watering, fertilizing, and weeding as it travels. The Elves are trying to figure out how far the robot's current program will take it.

The waypoints appear in a repeating pattern of six colors: red (r), orange (o), yellow (y), green (g), blue (b), and violet (v). The robot starts at a red waypoint. So, the first few waypoints look like this:

roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv...
The robot has a program (your puzzle input) which tells it which color of waypoint to go to next. The robot always goes to the very next waypoint of the indicated color. So, if the robot were at a red waypoint, an instruction of o would cause it to travel a distance of 1 (to the waypoint directly in front of it), while an instruction of r would cause it to travel a distance of 6 before it found the next red waypoint.

For example, using ^ to mark the robot's current position, suppose the robot had a program of obbvb:

roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv
^ initial robot position

roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv
 ^ robot travels distance 1 to next orange waypoint

roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv
    ^ robot travels distance 3 to next blue waypoint

roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv
          ^ robot travels distance 6 to next blue waypoint

roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv
           ^ robot travels distance 1 to next violet waypoint

roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv
                ^ robot travels distance 5 to next blue waypoint
After these instructions, the robot has traveled a total distance of 16.

Here are a few more examples:

A robot with program roygbv would travel a total distance of 11.
A robot with program vbgyor would travel a total distance of 30.
A robot with program vvvvvv would travel a total distance of 35.
However, the robot's actual program is much longer. Starting at a red waypoint, what distance would the program cause the robot to travel?


*/
