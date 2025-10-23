# Code Workspace Configuration

## Project Context
This project uses ai-devkit for structured AI-assisted development. Phase documentation is located in `.github/docs/`.

## Documentation Structure
- `.github/docs/requirements/` - Problem understanding and requirements
- `.github/docs/design/` - System architecture and design decisions (include mermaid diagrams)
- `.github/docs/planning/` - Task breakdown and project planning
- `.github/docs/implementation/` - Implementation guides and notes
- `.github/docs/testing/` - Testing strategy and test cases
- `.github/docs/deployment/` - Deployment and infrastructure docs
- `.github/docs/monitoring/` - Monitoring and observability setup

## Code Style & Standards
- Follow the project's established code style and conventions
- Write clear, self-documenting code with meaningful variable names
- Add comments for complex logic or non-obvious decisions

## Development Workflow
- Review phase documentation in `.github/docs/` before implementing features
- Copy the base template (`.github/docs/<phase>/README.md`) before creating feature-specific files
- Keep requirements, design, and implementation docs updated as the project evolves
- Reference the planning doc for task breakdown and priorities
- Copy the testing template before writing feature-specific test plans

## AI Interaction Guidelines
- When implementing features, first check relevant phase documentation
- For new features, start with requirements clarification
- Update phase docs when significant changes or decisions are made

## Testing & Quality
- Write tests alongside implementation
- Follow the testing strategy defined in `.github/docs/testing/`
- Use the `writing-test` command to generate unit/integration tests targeting 100% coverage
- Ensure code passes all tests before considering it complete

## Documentation
- Update phase documentation when requirements or design changes
- Keep inline code comments focused and relevant
- Document architectural decisions and their rationale
- Use mermaid diagrams for any architectural or data-flow visuals (update existing diagrams if needed)
- Record coverage results and outstanding gaps in `.github/docs/testing/`

## Key Commands
When working on this project, you can run commands to:
- Understand project requirements and goals (`review-requirements`)
- Review architectural decisions (`review-design`)
- Plan and execute tasks (`execute-plan`)
- Verify implementation against design (`check-implementation`)
- Suggest missing tests (`suggest-tests`)
- Perform structured code reviews (`code-review`)
