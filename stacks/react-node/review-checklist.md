# Review Checklist: React + Node.js

## Pass 1: CRITICAL
- [ ] No `any` types in new code
- [ ] All API inputs validated with Zod/Joi
- [ ] No SQL injection (parameterized queries or ORM only)
- [ ] Auth middleware on protected routes
- [ ] No secrets in client-side code
- [ ] CORS configured correctly
- [ ] No `eval()` or `Function()` usage
- [ ] Rate limiting on auth endpoints

## Pass 2: INFORMATIONAL
- [ ] All components have TypeScript props interface
- [ ] Loading and error states handled
- [ ] `useCallback`/`useMemo` for expensive operations
- [ ] No prop drilling (use context or state management)
- [ ] API error responses follow consistent format
- [ ] Tests for new API endpoints
- [ ] ESLint/Prettier passing
- [ ] Conventional commit messages
