// ponytail: wall-clock budgets were tuned on a fast desktop; shared CI runners
// are 2-3x slower and vary run to run. 4x still catches an accidental full
// relayout or quadratic slowdown. Lower it if CI ever gets dedicated runners.
export const PERF_SLACK = 4;
