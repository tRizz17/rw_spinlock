Assignment Questions:

Q - Note that the reader_count is atomic, and the writer_count is not. Explain why this is acceptable, why reader_count must be atomic, and why writer_count needn't be atomic.

A - Because there can be multiple readers, we might have a very large count and have to update the reader_count while multiple readers are trying to access the reader_lock. However, only one writer can have the lock at a time, so writer_count will always either be 1 or 0.

Q - Explain how writers could be starved by this solution.

A - There are two ways that writers could be starved by this solution. If there is a large volume of readers, or even just one reader that never gives up the lock, then a writer can never obtain the lock. Similarly with a single writer, if that one writer never gives up the lock it could starve all the other writers.