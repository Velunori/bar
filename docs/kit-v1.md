# Shared kit ownership

The kit is now owned by the independent [Velunori Library](https://github.com/Velunori/lib#readme), API 1 / version 1.x. The bar is a consumer, not a dependency of other plugins. See [the migration notes](library-migration.md).

Plugins import the real sibling `../lib/kit` directory. Shared components and their API are documented in the library repository. The previous historical kit contract shipped inside core; its existing consumers must be migrated together before retiring that source path.
