import { types as T } from "../deps.ts";

export const migration: T.ExpectedExports.migration = async (
  effects,
  _version,
  _direction
) => {
  // No migrations needed for initial release
  // Future versions can add migration logic here
  return { configured: true };
};
