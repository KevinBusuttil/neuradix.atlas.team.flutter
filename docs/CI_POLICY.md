# Atlas CI and validation policy

Normal code pushes to main and pull requests run one Ubuntu job: locked dependency
resolution, analysis and the combined Core/Hub/edition tests. Documentation-only
changes do not start native build matrices. Superseded runs are cancelled and
Flutter dependencies are cached. Do not duplicate the full suite in several
acceptance jobs on every commit.

`full-acceptance.yml` retains the inherited comprehensive acceptance and pinned
Team-backend integration jobs as an explicit workflow. Use it for changes to
shared posting/authority/protocol/storage contracts and release candidates.
`release-build.yml` retains native unsigned and protected signed builds as an
explicit workflow. Run affected native targets when packaging or bridge changes
require them; device acceptance is separate. `marketing-screenshots.yml` is
explicit so documentation/package changes cannot trigger automated rendering
and commits unexpectedly.

The initial Core/Hub consolidation changes packaging and adds edition authority
guards. Its status document must distinguish local unit/widget coverage from
unexecuted native, server and physical-device checks. Manual workflow availability
is not evidence that these checks ran. Future milestones follow this policy and
record why a heavier check was needed, what ran and what remains unverified.

Use two concurrent test suites in the normal job and a bounded two-minute test timeout. Database/backup cases can exceed the default timeout on slower runners; keep failures visible and investigate hangs instead of retrying the whole matrix.
