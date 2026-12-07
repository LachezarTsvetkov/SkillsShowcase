## Structure

```
<topic>/
    NN-<exercise-name>/
        README.md    the task: what the exercise asks for
        src/         my solution
        tests/       tests proving the solution works
        NOTES.md     what I learned, pitfalls, mistakes
    projects/        small standalone projects
```

## C++ topics

### Modern C++
- [🚢] Templates
- [🚢] Concepts and constraints (`requires`, standard concepts)
- [🚢] Memory: ownership, smart pointers, custom allocators
- [🚢] Move semantics and perfect forwarding

### Algorithms
- [🚢] Search: linear, binary, BFS, DFS
- [🚢] Sort: bubble, insertion, merge, quick, heap

### Data structures
- [🚢] Linked list, stack, queue
- [🚢] Binary search tree
- [🚢] Graph, minimum spanning tree

### OOP
- [🚢] Classes, encapsulation, inheritance, polymorphism

## Projects
- [🚢] `BoardGame_Logic`: Simple logic for a card game (cards, monster and spell cards, deck)

## Building

1. Run `Generateprojects.bat` (premake, Visual Studio 2026).
2. Open `build/SkillsShowcase.slnx`. Everything generated lives in `build/`, which is not committed.
3. Build and run the tests through Test Explorer.

## Adding an exercise

1. Create `<Topic>/<Subtopic>/NN-<ExerciseName>/` with a `src/` and a `tests/` folder (both need at least one file).
2. Re-run `Generateprojects.bat`.

Every folder containing both `src/` and `tests/` automatically becomes its own test project, so an unfinished exercise never breaks the build of the others.
