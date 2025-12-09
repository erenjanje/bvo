#include <iup.h>
#include <stddef.h>

int main() {
	Ihandle* dialog;
	Ihandle* vbox;
	Ihandle* label;
	IupOpen(NULL, NULL);

	dialog = IupDialog(NULL);
	IupSetAttribute(dialog, "SIZE", "HALFxHALF");
	vbox = IupVbox(NULL);
	label = IupLabel("Hello, IUP!");
	IupAppend(vbox, label);
	IupAppend(dialog, vbox);

	IupShowXY(dialog, IUP_DEFAULT, IUP_DEFAULT);
	IupMainLoop();

	IupClose();
	return 0;
}

