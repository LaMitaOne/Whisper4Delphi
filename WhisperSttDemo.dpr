program WhisperSttDemo;

uses
  Vcl.Forms,
  uMain in 'uMain.pas' {FrmWhisperDemo},
  Yutani.Audio.Whisper in 'Yutani.Audio.Whisper.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFrmWhisperDemo, FrmWhisperDemo);
  Application.Run;
end.
