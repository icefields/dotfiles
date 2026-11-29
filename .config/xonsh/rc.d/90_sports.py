if not XSH.env.get("XONSH_INTERACTIVE", False):
    pass
else:    
    aliases["mlb-scores"] = 'python3 ' + str(Paths.SHELL_COMMON_SCRIPTS_DIR / 'SportsFetch/sports.py') + ' mlb scores && python3 ' + str(Paths.SHELL_COMMON_SCRIPTS_DIR / 'SportsFetch/sports.py') + ' mlb scores --last 2'
    aliases["mlb-standings"] = 'python3 ' + str(Paths.SHELL_COMMON_SCRIPTS_DIR / 'SportsFetch/sports.py') + ' mlb standings'
    aliases["nhl-scores"] = 'python3 ' + str(Paths.SHELL_COMMON_SCRIPTS_DIR / 'SportsFetch/sports.py') + ' nhl scores && python3 ' + str(Paths.SHELL_COMMON_SCRIPTS_DIR / 'SportsFetch/sports.py') + ' nhl scores --last 2'

    def npbfetch(args=None):
        import glob

        libPath = __xonsh__.env['NPB_FETCH_PATH'][0]
        if isinstance(libPath, list):
            libPath = libPath[0]
        libPathVenvStr = f"{str(libPath)}/.venv/lib/python*/site-packages"
        venvSite = glob.glob(libPathVenvStr)
        if venvSite:
            sys.path.insert(0, venvSite[0])
        sys.path.insert(0, libPath)

        from datetime import date, timedelta
        from npb import NpbClient

        year = date.today().year

        with NpbClient() as c:
            today = date.today()
            start = today - timedelta(days=2)
            games = c.schedule.date_range(start, today)
            for g in games:
                print(f"{g.display_date}\t{g.score_str}\t{g.status}")
            print()
            for r in c.standings.central(year):
                print(f"{r.rank}. {r.team_name}\t{r.record_str}\tGB:{r.games_behind}")
            print()
            for r in c.standings.pacific(year):
                print(f"{r.rank}. {r.team_name}\t{r.record_str}\tGB:{r.games_behind}")

