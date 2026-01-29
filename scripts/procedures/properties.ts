import { types as T, compat } from "../deps.ts";

export const properties: T.ExpectedExports.properties = async (effects) => {
  const result: T.Properties = {};
  
  return compat.properties(effects, result);
};
