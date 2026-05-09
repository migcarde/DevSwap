# Workflow: /startcycle

## Step 1: Specification (@pm)
Read SPECS.md and DESIGN.md. Draft a Technical Specification
for the requested feature. Save to
production_artifacts/Technical_Specification.md.
Pause and ask for user approval.

## Step 2: Implementation (@engineer)
Read the approved Technical_Specification.md.
Read DESIGN.md for all visual decisions.
Implement the feature in lib/ following Clean Architecture.
Use Riverpod providers in lib/presentation/providers/.

## Step 3: Quality Assurance (@qa)
Read the Technical_Specification.md.
Audit all new/modified files in lib/.
Run flutter analyze. Run flutter test.
Fix any issues found. Report results.

## Step 4: Deployment (@devops)
Run flutter pub get.
Run flutter analyze (confirm zero warnings).
Run flutter test (confirm all pass).
Run flutter run and provide device target to user.