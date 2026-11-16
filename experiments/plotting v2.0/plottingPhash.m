function varargout = plottingPhash(varargin)
% PLOTTINGPHASH MATLAB code for plottingPhash.fig
%      PLOTTINGPHASH, by itself, creates a new PLOTTINGPHASH or raises the existing
%      singleton*.
%
%      H = PLOTTINGPHASH returns the handle to a new PLOTTINGPHASH or the handle to
%      the existing singleton*.
%
%      PLOTTINGPHASH('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in PLOTTINGPHASH.M with the given input arguments.
%
%      PLOTTINGPHASH('Property','Value',...) creates a new PLOTTINGPHASH or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before plottingPhash_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to plottingPhash_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help plottingPhash

% Last Modified by GUIDE v2.5 01-Jan-2017 22:01:26

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @plottingPhash_OpeningFcn, ...
                   'gui_OutputFcn',  @plottingPhash_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
% End initialization code - DO NOT EDIT


% --- Executes just before plottingPhash is made visible.
function plottingPhash_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to plottingPhash (see VARARGIN)
filterSize_val = 10:5:100;
freqCrop = 10:5:50;
handles.filterVal = zeros(1, 162);
handles.FreqCrop = zeros(1, 162);
handles.Noise = 0;
handles.Distortion = 0;
handles.ImageNum = 1;
handles.val = zeros(1,9);
temp = 0;
for j = 1:18
    for i = 1:9
        [handles.ImagePath, handles.ImageNum1 ,handles.val(i+temp),legendName] = value(filterSize_val(j), freqCrop(i), handles.Noise, handles.Distortion, handles.ImageNum, get(handles.cosineFlag, 'value'), get(handles.stdFlag, 'value'));
        handles.filterVal(i+temp) = filterSize_val(j);
        handles.FreqCrop(i+temp) = freqCrop(i);
    end
    temp = temp + 9;
end
axes(handles.axes1);
createFit(handles.filterVal, handles.FreqCrop, handles.val, handles.Noise,handles.Distortion, legendName);
colorbar;
axes(handles.axes2);
imshow(handles.ImagePath);
handles.text6.String = num2str(handles.ImageNum1);
% Choose default command line output for plottingPhash
handles.output = hObject;


% Update handles structure
guidata(hObject, handles);

% UIWAIT makes plottingPhash wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = plottingPhash_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on button press in Update.
function Update_Callback(hObject, eventdata, handles)
% hObject    handle to Update (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
%calling the value function for the plot
for k = 1:162
   [handles.ImagePath, handles.ImageNum1, handles.val(k), legendName] = value(handles.filterVal(k), handles.FreqCrop(k), handles.Noise, handles.Distortion, handles.ImageNum, get(handles.cosineFlag, 'value'), get(handles.stdFlag, 'value'));
end
axes(handles.axes1);
createFit(handles.filterVal, handles.FreqCrop, handles.val, handles.Noise,handles.Distortion, legendName);
colorbar;
guidata(hObject, handles);
axes(handles.axes2);
imshow(handles.ImagePath);
handles.text6.String =num2str(handles.ImageNum1);

% --- Executes on button press in PreviousImage.
function PreviousImage_Callback(hObject, eventdata, handles)

% hObject    handle to PreviousImage (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
if(handles.ImageNum < 400) && (handles.ImageNum > 0)
    handles.ImageNum = handles.ImageNum - 1;
end
%%handles.text6.String = num2str(handles.ImageNum);
guidata(hObject, handles);

% --- Executes on button press in NextImage.
function NextImage_Callback(hObject, eventdata, handles)
% hObject    handle to NextImage (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
if(handles.ImageNum > 0) && (handles.ImageNum < 400)
    handles.ImageNum = handles.ImageNum + 1;
end
%%handles.text6.String = num2str(handles.ImageNum1);
guidata(hObject, handles);


% --- Executes on button press in TargetImage.
function TargetImage_Callback(hObject, eventdata, handles)
% hObject    handle to TargetImage (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
Image = imread(handles.ImagePath);
Image = imnoise(Image, 'gaussian', handles.Noise);
disp(handles.Distortion);
Image = distortion(Image, handles.Distortion);
%%axes(handles.axes2);
figure, imshow(Image);

% --- Executes on button press in cosineFlag.
function NoiseVal_Callback(hObject, eventdata, handles)
% hObject    handle to cosineVal (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of cosineFlag
str = hObject.String;
handles.Noise = str2double(str(hObject.Value));
guidata(hObject, handles);
% --- Executes on button press in stdFlag.
function stdFlag_Callback(hObject, eventdata, handles)
% hObject    handle to stdFlag (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of stdFlag


% --- Executes during object creation, after setting all properties.
function NoiseVal_CreateFcn(hObject, eventdata, handles)
% hObject    handle to NoiseVal (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in DistortionVal.
function DistortionVal_Callback(hObject, eventdata, handles)
% hObject    handle to DistortionVal (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns DistortionVal contents as cell array
%        contents{get(hObject,'Value')} returns selected item from DistortionVal
str = hObject.String;
handles.Distortion = str2double(str(hObject.Value));
guidata(hObject, handles);
% --- Executes during object creation, after setting all properties.
function DistortionVal_CreateFcn(hObject, eventdata, handles)
% hObject    handle to DistortionVal (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
