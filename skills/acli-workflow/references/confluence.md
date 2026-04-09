# acli Confluence — Command Reference

## Pages

```bash
acli confluence page view --id PAGE-ID
acli confluence page view --id PAGE-ID --json
acli confluence page view --id PAGE-ID --body-format storage --json
acli confluence page view --id PAGE-ID --include-direct-children
```

## Spaces

```bash
acli confluence space list
acli confluence space list --json
acli confluence space view --id SPACE-ID
acli confluence space view --id SPACE-ID --include-all --json
```

## Blog Posts

```bash
acli confluence blog list --space-id SPACE-ID
acli confluence blog list --space-id SPACE-ID --json
acli confluence blog view --id POST-ID --json
acli confluence blog view --id POST-ID --body-format storage --json
```
