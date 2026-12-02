/***** DAY 1 *****/
/* https://adventofcode.com/2026/day/1 */
/* SETUP */
/*
DECLARE @inp varchar(max) = ''
*/
/**** BOILERPLATE PUZZLE INPUT ****/
DROP TABLE IF EXISTS #puzzleInput

DECLARE @rawFile varchar(max)

/** Read the file into a string **/
SELECT @rawFile = BulkColumn
FROM OPENROWSET(BULK 'C:\dev\aoc\2026\sql\AOC_2026_Day01_input_test.txt', SINGLE_CLOB) AS inputFile /** TEST INPUT **/
--FROM OPENROWSET(BULK 'C:\dev\aoc\2026\sql\AOC_2026_Day01_input.txt', SINGLE_CLOB) AS inputFile  /** PROD INPUT **/

SELECT
    ordinal AS LineNumber,
    value AS LineText
INTO #puzzleInput
FROM STRING_SPLIT(
    TRIM(CHAR(10) FROM REPLACE(@RawFile, CHAR(13), '')),
    CHAR(10),
    1
);
/*** Check input ***/
SELECT * FROM #puzzleInput

/**********************************************************************/

/* PART 1 */

/** Find a count of the unique nums and get the top 3 **/
;WITH topThree AS (
    SELECT LineText, COUNT(*) AS cnt
    FROM #puzzleInput
    GROUP BY LineText
    ORDER BY cnt DESC
    OFFSET 0 ROWS FETCH FIRST 3 ROWS ONLY
)
SELECT PRODUCT(CAST(LineText AS BIGINT)) AS ProductOfTop3
FROM topThree


/*
??? = CORRECT|INCORRECT.
*/

/**********************************************************************/

/* PART 2 */


/* CLEAR RESULTS
UPDATE #tmpInstructions SET instr = NULL
*/

/*
??? = INCORRECT, TOO HIGH/LOW.

*/


/*
NOTES:
Oops. I forgot that it started this year. I'm two days behind. I'll also be using AI prompts from
SSMS this year to help me with the SQL.
I thought about whether or not this would be cheating, but:
1) I'm not trying to get on the global leaderboard.
2) I'm kinda curious to see how it helps. It's already made me rething how I was setting up
the instructions.

- My initial go with BULK INSERT didn't work. Switching to another method.
- REGEXP_SPLIT_TO_TABLE doesn't allow for varchar(max), so I had to switch to STRING_SPLIT. Thanks AI. :-)

I now have my input parser for the year. Time for the puzzle.

Part 1:
This sounds easy, which is usually a big red flag in these puzzles. All it wants me to do is find the 3 most
common IDs in the list and multiply them together. I can do that with a simple GROUP BY and COUNT, then
ORDER BY COUNT DESC, and take the top 3. Then I can multiply them together.

---

My first attempt works with the test data, but if the last several years of this have taught me anything, it's
that there's always some twist in the way the puzzle works. I'm reading it, but I don't see anything about how
to deal with ties in the top 3. If there are 6 rows with the highest count, which one do I pick?

Gotta love AOC.

---


Part 2:

Lesson Learned:

*/

/**********************************************************************/

/********************
--- Day 1: Dusty Shed ---
"So, you know how we've been having such bad weather?" The Elf's hat is almost blown off her head as she leads you further into the outskirts of the North Pole complex. "The planes haven't been able to fly for a while, which means we're getting quite low on supplies. If we don't get new parts soon, we won't have time to make all the presents for Christmas!"

She leads you around a corner and toward a building you've never been inside. "Of course, we haven't always used planes." You almost trip over a long piece of metal as she slowly pushes open a rusty door on the side of the building. It takes your vision a few moments to adjust to the darkness; at first, all you can make out is dust and cobwebs.

"That brings us to our backup plan." You finally manage to resolve the large machine in the middle of the room: it's a giant Christmas train! Elves are hurriedly cleaning, organizing, loading, and otherwise preparing the train for immediate departure.

The Elf carefully leads you through the chaos. "There's an old rail network that reaches enough of the important facilities near here to get us what we need, if you're quick." Clearly, the Elves have already decided that you will be going on this mission.

To save Christmas, the Elves need you to return with the supplies they need by December 12th.

Collect stars by solving puzzles. Two puzzles will be made available on each day; the second puzzle is unlocked when you complete the first. Each puzzle grants one star. Good luck!

There are only six more types of things that the Elves need to find and load on the train before it can depart. All of the crates, tanks, boxes, and bins are labeled with the ID number of the type of thing they contain; the Elves have even found a list of each container's ID number (your puzzle input) for you to reference.

Unfortunately, although there was clearly a careful inventory management system at work here once, those records seem to have been lost, and so nobody remembers what each ID actually means.

You approach a group of Elves searching for the contraptions, gizmos, and apparatuses. They have had no luck searching through the hundreds of crates, but one of the Elves seems to recall that they used to have a lot of apparatuses and gizmos and contraptions.

Maybe there's a faster way to find what they're looking for: identify the three most common IDs in the list. For example:

57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76

In this list, the three most common IDs are 76, 57, and 43. Surely, these are the IDs for the gizmos, contraptions, and apparatuses! (Multiplying these IDs together gives 186276.)

Analyze your list of IDs. What do you get if you multiply together the three IDs which appear most often?

--- Part Two ---


********************/