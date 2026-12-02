<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/GroupTherapyOrg/.github/main/assets/logos/grouptherapy-banner-dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/GroupTherapyOrg/.github/main/assets/logos/grouptherapy-banner-light.svg">
  <img alt="Group Therapy: Julia compiled to the browser via WasmGC" src="https://raw.githubusercontent.com/GroupTherapyOrg/.github/main/assets/logos/grouptherapy-banner-light.svg" width="100%">
</picture>

<br>

**Julia for the browser, compiled cleanly to WebAssembly (WasmGC).**

A focused ecosystem of compilers, reactive web primitives, scientific plotting, static notebook publishing, and calm notebook workspaces written in pure Julia.

</div>

<br>

## The Stack

<table>
  <thead>
    <tr>
      <th align="center" width="72"></th>
      <th align="left" width="170">Package</th>
      <th align="left">Purpose</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td align="center" valign="middle">
        <picture>
          <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/GroupTherapyOrg/.github/main/assets/logos/wasmtarget-dark.svg">
          <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/GroupTherapyOrg/.github/main/assets/logos/wasmtarget-light.svg">
          <img alt="WasmTarget.jl" src="https://raw.githubusercontent.com/GroupTherapyOrg/.github/main/assets/logos/wasmtarget-light.svg" width="52" height="52">
        </picture>
      </td>
      <td valign="middle">
        <strong><a href="https://github.com/GroupTherapyOrg/WasmTarget.jl">WasmTarget.jl</a></strong>
      </td>
      <td valign="middle">
        Pure-Julia compiler from trim-verified Julia to standalone WasmGC.
      </td>
    </tr>
    <tr>
      <td align="center" valign="middle">
        <picture>
          <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/GroupTherapyOrg/.github/main/assets/logos/therapy-dark.svg">
          <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/GroupTherapyOrg/.github/main/assets/logos/therapy-light.svg">
          <img alt="Therapy.jl" src="https://raw.githubusercontent.com/GroupTherapyOrg/.github/main/assets/logos/therapy-light.svg" width="52" height="52">
        </picture>
      </td>
      <td valign="middle">
        <strong><a href="https://github.com/GroupTherapyOrg/Therapy.jl">Therapy.jl</a></strong>
      </td>
      <td valign="middle">
        Fine-grained reactive web framework with Astro-style Islands, SolidJS/Leptos signals, and WasmGC interactivity.
      </td>
    </tr>
    <tr>
      <td align="center" valign="middle">
        <picture>
          <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/GroupTherapyOrg/.github/main/assets/logos/wasmmakie-dark.svg">
          <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/GroupTherapyOrg/.github/main/assets/logos/wasmmakie-light.svg">
          <img alt="WasmMakie.jl" src="https://raw.githubusercontent.com/GroupTherapyOrg/.github/main/assets/logos/wasmmakie-light.svg" width="52" height="52">
        </picture>
      </td>
      <td valign="middle">
        <strong><a href="https://github.com/GroupTherapyOrg/WasmMakie.jl">WasmMakie.jl</a></strong>
      </td>
      <td valign="middle">
        Makie-compatible scientific plotting compiled to HTML Canvas2D via WasmGC.
      </td>
    </tr>
    <tr>
      <td align="center" valign="middle">
        <picture>
          <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/GroupTherapyOrg/.github/main/assets/logos/snapshot-dark.svg">
          <source media="(prefers-color-scheme: light)" srcset="https://raw.githubusercontent.com/GroupTherapyOrg/.github/main/assets/logos/snapshot-light.svg">
          <img alt="Snapshot.jl" src="https://raw.githubusercontent.com/GroupTherapyOrg/.github/main/assets/logos/snapshot-light.svg" width="52" height="52">
        </picture>
      </td>
      <td valign="middle">
        <strong><a href="https://github.com/GroupTherapyOrg/Snapshot.jl">Snapshot.jl</a></strong>
      </td>
      <td valign="middle">
        Publish reactive Pluto notebooks as standalone WasmGC pages with no Julia server.
      </td>
    </tr>
    <tr>
      <td align="center" valign="middle">
        <img alt="SpaceStation.jl" src="https://raw.githubusercontent.com/GroupTherapyOrg/SpaceStation.jl/main/frontend/img/spacestation.svg" width="44" height="44">
      </td>
      <td valign="middle">
        <strong><a href="https://github.com/GroupTherapyOrg/SpaceStation.jl">SpaceStation.jl</a></strong>
      </td>
      <td valign="middle">
        A calm workspace for Pluto notebooks, built for people and coding agents.
      </td>
    </tr>
  </tbody>
</table>

<br>

## Quick Links

- **Documentation:** [WasmTarget.jl](https://grouptherapyorg.github.io/WasmTarget.jl/) · [Therapy.jl](https://grouptherapyorg.github.io/Therapy.jl/) · [WasmMakie.jl](https://grouptherapyorg.github.io/WasmMakie.jl/) · [Snapshot.jl](https://grouptherapyorg.github.io/Snapshot.jl/)
- **Interactive Workspace Demo:** [spacestation-demo](https://github.com/GroupTherapyOrg/spacestation-demo)
- **Visual Identity & Tokens:** [DESIGN_SYSTEM.md](https://github.com/GroupTherapyOrg/.github/blob/main/DESIGN_SYSTEM.md)
- **Reproducible Brand Assets:** [logos/generate_logos.jl](https://github.com/GroupTherapyOrg/.github/blob/main/logos/generate_logos.jl) (generated in pure Julia with `CairoMakie`)
