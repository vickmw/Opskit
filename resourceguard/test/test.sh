from textual.app import App, ComposeResult
from textual.widgets import Header, Footer, DataTable

class DiskApp(App):
    TITLE = "diskreport"
	BINDINGS = [("r", "refresh", "Refresh"), ("q", "quit", "Quit")]
	CSS = "DataTable { height: 1fr; }"    
def compose(self) -> ComposeResult:    
		        yield Header()
			yield DataTable()
			yield Footer()
def on_mount(self) -> None:                 
			t = self.query_one(DataTable)
			t.add_columns("Mount", "Used%")
			t.add_rows([("/", "41"), ("/var", "87")])
def action_refresh(self) -> None:
			DiskApp().run()

