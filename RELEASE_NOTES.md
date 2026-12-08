## What's new in 1.3.0

- **Endpoint dependencies**: a new **Dependencies** tab on every endpoint resolves everything it needs:
  - the objects of its request and responses, every object inside them, and the objects its steps use, each
    with why it is needed;
  - its error codes, the services its enrich steps call, and the libraries of its code;
  - what is missing, with a button to fix it. **Add the responses** adds the error responses its error codes need.
- **Download with dependencies**: one endpoint as a zip, with its OpenAPI or AsyncAPI spec, a self-contained
  JSON Schema per object, the dependency list, and a Maven project of its code alone.
- **Enrich from your own APIs**: an Enrich step can call one of the project's APIs and take its method, path,
  request and response objects. The request object is built from the current object by field name, and the link
  follows changes to the API.
- **Libraries of the generated code**: **Libraries…** on Generated code lists every library in the `pom.xml` and
  why. You can add a cache for enrich look-ups, JsonPath, MapStruct, Resilience4j, Actuator, OpenAPI UI, or any
  library by its Maven coordinates.
- **Generated code**:
  - each file imports only what it uses;
  - Camel routes keep retrying a broker that isn't up yet instead of stopping the application;
  - every generated project is checked to build, pass its own tests and start (`mvn verify`).
