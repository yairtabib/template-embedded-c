## Summary

<!-- 1-3 bullets describing what this PR does and why -->

## Changes

-

## Testing

### TDD Checklist
- [ ] Tests written FIRST (red-green-refactor followed)
- [ ] Unit tests pass: `ctest -L unit`
- [ ] Integration tests pass: `ctest -L integration`
- [ ] Coverage ≥ 80%: `ctest -T coverage`

### Security Checklist
- [ ] No hardcoded credentials or secrets
- [ ] All user/external inputs validated
- [ ] `snprintf` used (no `sprintf`/`strcpy`/`strcat`/`gets`)
- [ ] All `malloc`/`realloc` results checked
- [ ] No format-string vulnerabilities (`printf("%s", var)` not `printf(var)`)
- [ ] `SAFE_FREE` used (no raw `free` without NULL-set)

### Code Quality Checklist
- [ ] No new compiler warnings (`-Wall -Wextra -Werror`)
- [ ] ASan + UBSan clean (`make asan`)
- [ ] `cppcheck` / `clang-tidy` clean
- [ ] Functions ≤ 50 lines, files ≤ 800 lines
- [ ] Public API functions have Doxygen headers
- [ ] No C++ style comments (`//`) — C-style only (`/* */`)

## Related Issues

<!-- Closes #XX -->
