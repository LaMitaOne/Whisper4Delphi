object FrmWhisperDemo: TFrmWhisperDemo
  Left = 0
  Top = 0
  Caption = 'Whisper4Delphi - Microphone Speech-to-Text Demo'
  ClientHeight = 576
  ClientWidth = 640
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  TextHeight = 15
  object grpModel: TGroupBox
    Left = 8
    Top = 8
    Width = 624
    Height = 112
    Caption = 'Model (whisper.dll + GGML *.bin in .\whisper\)'
    TabOrder = 0
    object lblModels: TLabel
      Left = 12
      Top = 23
      Width = 200
      Height = 15
      Caption = 'GGML model (.\whisper\*.bin):'
    end
    object lblLanguage: TLabel
      Left = 470
      Top = 23
      Width = 56
      Height = 15
      Caption = 'Language:'
    end
    object cboModels: TComboBox
      Left = 12
      Top = 42
      Width = 440
      Height = 23
      Style = csDropDownList
      ItemHeight = 15
      TabOrder = 0
    end
    object cboLanguage: TComboBox
      Left = 470
      Top = 42
      Width = 142
      Height = 23
      Style = csDropDownList
      ItemHeight = 15
      TabOrder = 1
      OnChange = cboLanguageChange
      Items.Strings = (
        'auto (detect / code-switching)'
        'English (en)'
        'German (de)'
        'Spanish (es)'
        'French (fr)')
    end
    object btnBrowse: TButton
      Left = 12
      Top = 74
      Width = 108
      Height = 28
      Caption = 'Browse...'
      TabOrder = 2
      OnClick = btnBrowseClick
    end
    object btnDownloadModels: TButton
      Left = 128
      Top = 74
      Width = 200
      Height = 28
      Caption = 'Download GGML Models...'
      TabOrder = 3
      OnClick = btnDownloadModelsClick
    end
  end
  object grpDevice: TGroupBox
    Left = 8
    Top = 126
    Width = 624
    Height = 76
    Caption = 'Microphone'
    TabOrder = 1
    object lblDevice: TLabel
      Left = 12
      Top = 23
      Width = 70
      Height = 15
      Caption = 'Microphone:'
    end
    object cboDevices: TComboBox
      Left = 12
      Top = 42
      Width = 480
      Height = 23
      Style = csDropDownList
      ItemHeight = 15
      TabOrder = 0
    end
    object btnRefreshDevices: TButton
      Left = 500
      Top = 41
      Width = 112
      Height = 25
      Caption = 'Refresh'
      TabOrder = 1
      OnClick = btnRefreshDevicesClick
    end
  end
  object grpControl: TGroupBox
    Left = 8
    Top = 208
    Width = 624
    Height = 76
    Caption = 'Session'
    TabOrder = 2
    object lblFormat: TLabel
      Left = 400
      Top = 35
      Width = 210
      Height = 15
      Caption = '16000 Hz / 16-bit / mono (whisper format)'
    end
    object btnStart: TButton
      Left = 12
      Top = 28
      Width = 110
      Height = 28
      Caption = 'Start Listening'
      TabOrder = 0
      OnClick = btnStartClick
    end
    object btnStop: TButton
      Left = 130
      Top = 28
      Width = 72
      Height = 28
      Caption = 'Stop'
      TabOrder = 1
      OnClick = btnStopClick
    end
    object chkMute: TCheckBox
      Left = 214
      Top = 33
      Width = 64
      Height = 17
      Caption = 'Mute'
      TabOrder = 2
      OnClick = chkMuteClick
    end
    object btnFlush: TButton
      Left = 288
      Top = 28
      Width = 88
      Height = 28
      Caption = 'Flush'
      TabOrder = 3
      OnClick = btnFlushClick
    end
  end
  object lblPartialCap: TLabel
    Left = 8
    Top = 292
    Width = 40
    Height = 15
    Caption = 'Partial:'
  end
  object edtPartial: TEdit
    Left = 8
    Top = 310
    Width = 624
    Height = 23
    Anchors = [akLeft, akTop, akRight]
    ReadOnly = True
    TabOrder = 3
  end
  object lblFinalCap: TLabel
    Left = 8
    Top = 342
    Width = 90
    Height = 15
    Caption = 'Final transcript:'
  end
  object memFinal: TMemo
    Left = 8
    Top = 360
    Width = 624
    Height = 148
    Anchors = [akLeft, akTop, akRight, akBottom]
    ReadOnly = True
    ScrollBars = ssVertical
    TabOrder = 4
  end
  object pnlStatus: TPanel
    Left = 0
    Top = 508
    Width = 640
    Height = 68
    Align = alBottom
    TabOrder = 5
    object lblLibStatus: TLabel
      Left = 8
      Top = 8
      Width = 624
      Height = 15
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'whisper.dll: -'
    end
    object lblWhisperStatus: TLabel
      Left = 8
      Top = 28
      Width = 624
      Height = 15
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Recognizer: not created'
    end
    object lblCaptureStatus: TLabel
      Left = 8
      Top = 48
      Width = 624
      Height = 15
      Anchors = [akLeft, akTop, akRight]
      AutoSize = False
      Caption = 'Capture: stopped'
    end
  end
end
