//** Chart Class **//
//Chart is the base object (root level) on which the whole charting model will be based
_root.Chart = function() {
	//** Initialize the objects within this class **//
	//Chart.xmlDoc represents the complete XML data supplied to FusionCharts
	this.xmlDoc = new XML();
	//Chart.data is an array which would be used to store data
	this.data = new Array();
	//Chart.Params would be used to store the graph properties
	this.Params = new Object();
	//Chart.Constants would be used to store the graph constants
	this.Constants = new Object();
	//** Set the data/properties of a few objects **/
	//Params.num indicates the number of data sets passed to the graph
	this.Params.num = 0;
	//Params.sumOfValues represents the sum of each value of the pie chart
	//This would later be used to calculate the circular per unit pixel factor
	this.Params.sumOfValues = 0;
	//Params.flgIsUrlProvided is a flag which indicates the mode in which the data was provided to the graph
	this.Params.flgIsUrlProvided = 1;
	//Now - a few counters to keep a track of the Navigation system.
	this.Params.currStartIndex = 1;
	this.Params.currEndIndex = 1;
	//Constants.isLocal indicates the mode in which the graph is running - Local means no-cache
	this.Constants.isLocal = _root.Functions.getCorrectValue(_root.IsLocal, "0");
	//Constants.defaultDataFile indicates the XML file to be searched by default when no data specification has been provided
	this.Constants.defaultDataFile = _root.Functions.getCorrectValue(_root.defaultDataFile, "Data.xml");
	this.Constants.strLoadingMessage = _root.Functions.getCorrectValue(_root.strLoadingMessage, "Loading...");
	this.Constants.strProcessingMessageHeading = _root.Functions.getCorrectValue(_root.strProcessingMessageHeading, "<B>Loading Data</B>");
	this.Constants.strProcessingMessage = _root.Functions.getCorrectValue(_root.strProcessingMessage, "Please wait while the data is being loaded and processed. It will take just a moment.");
	this.Constants.strXMLErrorHeading = _root.Functions.getCorrectValue(_root.strXMLErrorHeading, "<B>An error occurred</B>");
	this.Constants.strXMLErrorMessage = _root.Functions.getCorrectValue(_root.strXMLErrorMessage, "An error occurred while processing the data. Please refresh the page. If the error persists, please contact the webmaster.");
	this.Constants.preLoaderBorderColor = _root.Functions.formatHexColor(_root.Functions.getCorrectValue(_root.preLoaderBorderColor, "000080"));
	this.Constants.preLoaderBgColor = _root.Functions.formatHexColor(_root.Functions.getCorrectValue(_root.preLoaderBgColor, "ADADD1"));
	this.Constants.shadowDarkIntensity = Number(_root.Functions.getCorrectValue(_root.shadowDarkIntensity, 0.80));
	this.Constants.shadowDarkerIntensity = Number(_root.Functions.getCorrectValue(_root.shadowDarkerIntensity, 0.65));
	this.Constants.plotAreaLeftMargin = Number(_root.Functions.getCorrectValue(_root.plotAreaLeftMargin, 10));
	this.Constants.plotAreaRightMargin = Number(_root.Functions.getCorrectValue(_root.plotAreaRightMargin, 10));
	this.Constants.plotAreaX = 70;
	this.Constants.plotAreaY = 343;
	this.Constants.stageWidth = 165;
	this.Constants.plotAreaWidth = Number(_root.Functions.getCorrectValue(_root.plotAreaWidth, 462));
	this.Constants.plotAreaHeight = Number(_root.Functions.getCorrectValue(_root.plotAreaHeight, 300));
	this.Constants.spacingArea = Number(_root.Functions.getCorrectValue(_root.spacingArea, 50));
	this.Constants.sliceSpacingDistance = Number(_root.Functions.getCorrectValue(_root.sliceSpacingDistance, 30));
	this.Constants.shadowDepth = Number(_root.Functions.getCorrectValue(_root.shadowDepth, 12));
	this.Constants.pieShadowIntensity = Number(_root.Functions.getCorrectValue(_root.pieShadowIntensity, 0.80));
	this.Constants.numLegendLine = Number(_root.Functions.getCorrectValue(_root.numLegendLine, 8));
	this.Constants.yRadiusScale = Number(_root.Functions.getCorrectValue(_root.yRadiusScale, 70));
	this.Constants.xRadius = Number(_root.Functions.getCorrectValue(_root.xRadius, 100));
	this.Constants.pieOriginX = Number(_root.Functions.getCorrectValue(_root.pieOriginX, 200));
	this.Constants.pieOriginY = Number(_root.Functions.getCorrectValue(_root.pieOriginY, 270));
	this.Constants.nameTbDistance = Number(_root.Functions.getCorrectValue(_root.nameTbDistance, 25));
	this.Constants.showLegend = Number(_root.Functions.getCorrectValue(_root.showLegend, 1));
	this.Constants.legendBoxX = Number(_root.Functions.getCorrectValue(_root.legendBoxX, 340));
	this.Constants.legendBoxY = Number(_root.Functions.getCorrectValue(_root.legendBoxY, 80));
	this.Constants.legendBoxHeight = Number(_root.Functions.getCorrectValue(_root.legendBoxHeight, 220));
	this.Constants.legendBoxWidth = Number(_root.Functions.getCorrectValue(_root.legendBoxWidth, 175));
	this.Constants.legendBoxItems = Number(_root.Functions.getCorrectValue(_root.legendBoxItems, 8));
	this.Constants.legendItemHorSpacing = Number(_root.Functions.getCorrectValue(_root.legendItemHorSpacing, 5));
	this.Constants.legendItemVerSpacing = Number(_root.Functions.getCorrectValue(_root.legendItemVerSpacing, 5));
	this.Constants.legendItemHeight = Number(_root.Functions.getCorrectValue(_root.legendItemHeight, 21));
	this.Constants.navBtnSpacingX = Number(_root.Functions.getCorrectValue(_root.navBtnSpacingX, 3));
};
//** Nested Objects **//
Chart.dataSet = function(dataName, dataValue, dataColor, dataLink, isSliced) {
	//Chart.dataSet indicates an object which is gonna contain the data for a particular set
	this.name = dataName;
	this.value = dataValue;
	this.color = dataColor;
	this.link = dataLink;
	this.isSliced = isSliced;
	//Cumulative value
	this.cumValue = 0;
	this.xpos = 0;
	this.ypos = 0;
	this.height = 0;
	this.width = 0;
	this.percentValue = 0;
	//Position of the value textbox
	this.valueTbX = 0;
	this.valueTbY = 0;
	//Hover Caption Box Width
	this.hoverCapBoxWidth = 0;
};
//** Methods **//
Chart.prototype.loadData = function() {
	//This method is used to load the XML data provided either via dataUrl way or the dataXML way
	//We intend to create a request for the XML Document(from the server/local disk)
	//The data source for this XML Data has been provided to us using the OBJECT/EMBED Method
	//i.e, the data source URL will be contained in _root.dataurl or _root.dataXML
	//We copy the contents of _root.dataurl into a variable called xmldocurl
	//We use var to indicate method scope variabales here
	var xmlDocUrl = _root.dataUrl;
	//Now we set a flag to indicate whether it was the data url that was provided to us or the complete data xml
	//By default, it's set to 1, which indicates that the data URL has been provided to us
	var flgIsUrlProvided = 1;
	//Now if no data source/data xml has been provided, we simply set the Data Source to the default Data URL
	if (xmlDocUrl.length<1) {
		if (_root.dataXml == "" || _root.dataXml == null || _root.dataXml == undefined) {
			//Set the default XML data doc to the one specified in Constants objects
			xmlDocUrl = this.Constants.defaultDataFile;
		} else {
			//flgIsUrlProvided 2 means that we have been provided the complete XML data
			flgIsUrlProvided = 2;
		}
	}
	//---------------------------------------------//
	//Now, if the data URL has been provided, we  replace the * in the data url that we had passed from the server side script.
	//** Filtering process **//
	if (flgIsUrlProvided == 1) {
		xmlDocUrl = new String(xmlDocUrl);
		var arrUrl = new Array();
		arrUrl = xmlDocUrl.split("*");
		var finUrl = "";
		for (loopvar=0; loopvar<arrUrl.length; loopvar++) {
			if (loopvar == 0) {
				finUrl = arrUrl[0];
			} else if (loopvar == 1) {
				finUrl = finUrl+"?"+arrUrl[1];
			} else {
				finUrl = finUrl+"&"+arrUrl[loopvar];
			}
		}
	}
	//---------------------------------------------//
	//** Stop Caching procedure **//
	//If not in local mode, append the time at the end of the Data URL
	//so that a new XML document is sent by the server for each request
	//and it is not cached
	if (this.Constants.isLocal != "1") {
		if (finUrl.indexOf("?") == -1) {
			//If a ? exists in the data url
			finUrl = finUrl+"?curr="+getTimer();
		} else {
			//If a ? does not exists in the data url
			finUrl = finUrl+"&curr="+getTimer();
		}
	}
	//---------------------------------------------//
	//We now instantiate the XML Document Object
	//** Load XML Document **//
	if (flgIsUrlProvided == 1) {
		_root.XMLDataDoc = new XML();
		XMLDataDoc.load(finUrl);
	} else {
		var directXml = new String(_root.dataXml);
		_root.XMLDataDoc = new XML(directXml);
	}
	this.Params.flgIsUrlProvided = flgIsUrlProvided;
};
Chart.prototype.isDataLoaded = function() {
	//This method checks whether the XML data has been completely downloaded
	//into FusionCharts or not.
	if ((this.Params.flgIsUrlProvided == 1 && _root.XMLDataDoc.loaded && _root.XMLDataDoc.hasChildNodes) || (this.Params.flgIsUrlProvided == 2)) {
		return true;
	} else {
		return false;
	}
};
Chart.prototype.isDataErrorFree = function() {
	//This method checks whether the XML data passed to the chart
	//is well-formed or contains any error
	if (_root.XMLDataDoc.status == 0) {
		return true;
	} else {
		return false;
	}
};
Chart.prototype.setData = function() {
	//This method allocates the XML Data document present in the _root timeline
	//to the class XML object xmlDoc
	this.xmlDoc = _root.XMLDataDoc;
	//Delete the root level XML doc to free resources
	delete _root.XMLDataDoc;
};
Chart.prototype.parseData = function() {
	//In this function, we parse the XML document and store the values into different objects classified together under the Chart Class
	var levelOneNodes = this.xmlDoc.childNodes;
	//Iterate through each level one node to search for the graph node
	for (i=0; i<=levelOneNodes.length; i++) {
		//Check if the node name is Graph
		if (levelOneNodes[i].nodeName.toUpperCase() == "GRAPH") {
			//The current node is GRAPH node
			//So, extract the properties of the graph (which have been provided as attributes of the GRAPH node)
			this.Params.bgColor = _root.Functions.formatHexColor(_root.Functions.getCorrectValue(levelOneNodes[i].attributes.bgColor, "FFFFFF"));
			this.Params.canvasBgColor = _root.Functions.formatHexColor(_root.Functions.getCorrectValue(levelOneNodes[i].attributes.canvasBgColor, "CCCCCC"));
			this.Params.xAxisName = _root.Functions.getCorrectValue(levelOneNodes[i].attributes.xAxisName, " ");
			this.Params.caption = _root.Functions.getCorrectValue(levelOneNodes[i].attributes.caption, " ");
			this.Params.subCaption = _root.Functions.getCorrectValue(levelOneNodes[i].attributes.subCaption, " ");
			this.Params.showValues = Number(_root.Functions.getCorrectValue(levelOneNodes[i].attributes.showValues, "1"));
			this.Params.showGridBg = Number(_root.Functions.getCorrectValue(levelOneNodes[i].attributes.showGridBg, "1"));
			this.Params.gridBgColor = _root.Functions.formatHexColor(_root.Functions.getCorrectValue(levelOneNodes[i].attributes.gridBgColor, "F1F1F1"));
			this.Params.showHoverCap = Number(_root.Functions.getCorrectValue(levelOneNodes[i].attributes.showHoverCap, "1"));
			this.Params.hoverCapBg = _root.Functions.formatHexColor(_root.Functions.getCorrectValue(levelOneNodes[i].attributes.hoverCapBg, "F1F1F1"));
			this.Params.hoverCapBorder = _root.Functions.formatHexColor(_root.Functions.getCorrectValue(levelOneNodes[i].attributes.hoverCapBorder, "666666"));
			this.Params.hoverCapSepChar = _root.Functions.getCorrectValue(levelOneNodes[i].attributes.hoverCapSepChar, ",");
			this.Params.baseFont = _root.Functions.getCorrectValue(levelOneNodes[i].attributes.baseFont, "Verdana");
			this.Params.baseFontSize = Number(_root.Functions.getCorrectValue(levelOneNodes[i].attributes.baseFontSize, "9"));
			this.Params.baseFontColor = _root.Functions.formatHexColor(_root.Functions.getCorrectValue(levelOneNodes[i].attributes.baseFontColor, "000000"));
			this.Params.outCnvBaseFont = _root.Functions.getCorrectValue(levelOneNodes[i].attributes.outCnvBaseFont, this.Params.baseFont);
			this.Params.outCnvBaseFontSize = Number(_root.Functions.getCorrectValue(levelOneNodes[i].attributes.outCnvBaseFontSize, this.Params.baseFontSize));
			this.Params.outCnvBaseFontColor = _root.Functions.formatHexColor(_root.Functions.getCorrectValue(levelOneNodes[i].attributes.outCnvBaseFontColor, this.Params.baseFontColor));
			this.Params.showCanvas = Number(_root.Functions.getCorrectValue(levelOneNodes[i].attributes.showCanvas, "1"));
			this.Params.bgSWF = _root.Functions.getCorrectValue(levelOneNodes[i].attributes.bgSWF, "");
			this.Params.legendBoxBgColor = _root.Functions.formatHexColor(_root.Functions.getCorrectValue(levelOneNodes[i].attributes.legendboxbgcolor, "F1F1F1"));
			this.Params.legendBoxBrdrColor = _root.Functions.formatHexColor(_root.Functions.getCorrectValue(levelOneNodes[i].attributes.legendboxbrdrcolor, "333333"));
			this.Params.navBtnColor = _root.Functions.formatHexColor(_root.Functions.getCorrectValue(levelOneNodes[i].attributes.navbtncolor, "333333"));
			this.Params.formatNumber = Number(_root.Functions.getCorrectValue(levelOneNodes[i].attributes.formatNumber, "1"));
			this.Params.numberPrefix = _root.Functions.getCorrectValue(levelOneNodes[i].attributes.numberPrefix, "");
			this.Params.numberSuffix = _root.Functions.getCorrectValue(levelOneNodes[i].attributes.numberSuffix, "");
			//All the properties have been extracted
			//Therefore, now we move on to extract the data contained in SET nodes
			levelTwoNodes = levelOneNodes[i].childNodes;
			for (j=0; j<=levelTwoNodes.length; j++) {
				//Here, we check whether a node is a SET Node or a TRENDLine node
				if (levelTwoNodes[j].nodeName.toUpperCase() == "SET") {
					//Means the node contains a data set
					//So, extract the data
					//First, increment the counter by 1
					this.Params.num++;
					var dataName = levelTwoNodes[j].attributes.name;
					var dataValue = Number(_root.Functions.getCorrectValue(levelTwoNodes[j].attributes.value, "0"));
					var dataColor = _root.Functions.formatHexColor(_root.Functions.getCorrectValue(levelTwoNodes[j].attributes.color, "FFE873"));
					var dataLink = levelTwoNodes[j].attributes.link;
					var isSliced = Number(_root.Functions.getCorrectValue(levelTwoNodes[j].attributes.isSliced, "0"));
					//Add to the sum
					this.Params.sumOfValues = this.Params.sumOfValues+dataValue;
					//Create the object
					this.data[this.Params.num] = new Chart.dataSet(dataName, dataValue, dataColor, dataLink, isSliced);
				}
			}
		}
	}
	//Now, remove the unwanted data/objects from memory
	delete levelTwoNodes;
	delete levelOneNodes;
	//Call the function to calculate the co-ordinates
	this.calcPoints();
};
Chart.prototype.calcPoints = function() {
	//This function calculates all the co-ordinates for the objects
	//Calculate the circular per unit pixel factor.
	this.Params.perUnitPixels = 360/this.Params.sumOfValues;
	//Calculate the cumulative value for each pie.
	for (i=1; i<=this.Params.Num; i++) {
		this.data[i].cumValue = Number(this.data[i-1].cumValue)+this.data[i].value;
		//Also, get the formatted percent value
		this.data[i].percentValue = _root.Functions.formatNumber((this.data[i].value/this.Params.sumOfValues)*100);
	}
	//Now calculate the cumulative angle
	for (i=1; i<=this.Params.Num; i++) {
		this.data[i].cumValue = this.data[i].cumValue*this.Params.perUnitPixels;
	}
	//Calculate the x and y positions of each pie slice
	for (i=1; i<=this.Params.Num; i++) {
		//Generate the x and y pos for each
		//First calculate the bisected angle
		angle = (this.data[i-1].cumValue+((this.data[i].cumValue-this.data[i-1].cumValue)/2))*(Math.PI/180);
		if (this.data[i].isSliced == 1) {
			//If the pie is a slice, then apply a different formula.
			//We have to shift the pie by this.Constants.sliceSpacingDistance pixels on the angular bisector line of the pie			
			var y = this.Constants.pieOriginY-(this.Constants.sliceSpacingDistance*Math.sin(angle));
			var x = this.Constants.pieOriginX+(this.Constants.sliceSpacingDistance*Math.cos(angle));
		} else {
			var x = this.Constants.pieOriginX;
			var y = this.Constants.pieOriginY;
		}
		//Calculate the hoverCapBox Width
		this.data[i].hoverCapBoxWidth = (this.data[i].name.length+Number(String(this.data[i].value).length)+2)*this.Params.baseFontSize;
		//Set it
		this.data[i].xPos = x;
		this.data[i].yPos = y;
		//Calculate the value textbox position
		var ValueTbY = ((y+this.Constants.shadowDepth+15)-(this.Constants.xRadius+this.Constants.nameTbDistance)*Math.sin(angle))*(this.Constants.yRadiusScale/100);
		//var valueTbY = (y-((this.Constants.xRadius+this.Constants.nameTbDistance)*Math.sin(angle)))*(this.Constants.yRadiusScale/100);
		var valueTbX = x+((this.Constants.xRadius+this.Constants.nameTbDistance)*Math.cos(angle));
		this.data[i].valueTbX = valueTbX;
		this.data[i].valueTbY = valueTbY;
	}
	//Calculate the available spacing between two legend items
	this.Params.legendItemSpacing = ((this.Constants.legendBoxHeight-((this.Constants.legendBoxItems+1)*this.Constants.legendItemHeight))/this.Params.Num);
	//Calculate the currend end line
	if (this.Params.currStartIndex+this.Constants.legendBoxItems-1<=this.Params.Num) {
		this.Params.currEndIndex = this.Params.currStartIndex+this.Constants.legendBoxItems-1;
	} else {
		this.Params.currEndIndex = this.Params.Num;
	}
};
Chart.prototype.setBackground = function() {
	//This function sets the background
	clrbg = new Color("MovBg");
	clrbg.setRGB(parseInt(this.Params.bgColor, 16));
};
Chart.prototype.loadBackground = function() {
	//This function loads the background swf
	if (this.Params.bgSWF != "") {
		MovBgHolder.loadMovie(this.Params.bgSWF);
	}
	// *** Note ***
	//Setting the visible property of MovBgHolder to false wont hide the skin
	//We need to set its alpha to 0 in order to hide it
};
Chart.prototype.renderGridBG = function() {
	//This function renders the grid bg and sets its color
	//First, a check is made as to whether the grid bg is to be shown or not.
	if (this.Params.showGridBg == 1) {
		//If the grid bg is to be shown, then set its color
		clrGridBg = new Color("MovGridBg.Left");
		clrGridBg.setRGB(parseInt(this.Params.gridBgColor, 16));
		clrGridBg = new Color("MovGridBg.Right");
		clrGridBG.setDarkColor(this.Params.gridBgColor, this.Constants.shadowDarkIntensity);
	} else {
		//Hide the grid background
		setProperty("MovGridBg", _visible, false);
	}
};
Chart.prototype.renderCanvas = function() {
	//This function renders the canvas base and sets its color
	//First, a check is made as to whether the canvas base is to be shown or not.
	if (this.Params.showCanvas == 1) {
		//If the canvas is to be shown, then set its color
		clrCanvas = new Color("MovCanvas.Top");
		clrCanvas.setRGB(parseInt(this.Params.canvasBgColor, 16));
		clrCanvas = new Color("MovCanvas.Front");
		clrCanvas.setDarkColor(this.Params.canvasBgColor, this.Constants.shadowDarkIntensity);
		clrCanvas = new Color("MovCanvas.Side");
		clrCanvas.setDarkColor(this.Params.canvasBgColor, this.Constants.shadowDarkerIntensity);
	} else {
		//Hide the canvas
		setProperty("MovCanvas", _visible, false);
	}
};
Chart.prototype.setLabels = function() {
	//This function sets the text of various chart text boxes
	//First, the caption box
	tbGraphCaption = "<p align='center'><font face='"+this.Params.outCnvBaseFont+"' size='"+this.Params.outCnvBaseFontSize+"' color='#"+this.Params.outCnvBaseFontColor+"'><B>"+this.Params.caption+"</B></font></P>";
	//The sub-caption
	tbGraphSubCaption = "<p align='center'><font face='"+this.Params.outCnvBaseFont+"' size='"+this.Params.outCnvBaseFontSize+"' color='#"+this.Params.outCnvBaseFontColor+"'>"+this.Params.subCaption+"</font></P>";
};
Chart.prototype.renderHoverCap = function() {
	//This function renders the *raw* hover caption box with un-filled values
	//First check if Hover Caption box is required ?
	if (this.Params.showHoverCap == 1) {
		//Duplicate MovHoverBase to create a new Hover caption box in the specified level
		duplicateMovieClip("MovHoverBase", "MovHover", 10001);
		//Now, set its colors
		clrHover = new Color("MovHover.Bg");
		clrHover.setRGB(parseInt(this.Params.hoverCapBg, 16));
		clrHover = new Color("MovHover.Border");
		clrHover.setRGB(parseInt(this.Params.hoverCapBorder, 16));
		//Hide it by default
		setProperty("MovHover", _visible, false);
	}
	//Hide the base hover caption box
	setProperty("MovHoverBase", _visible, false);
};
Chart.prototype.setHoverCap = function(index) {
	//This function sets the position and the text values
	//of the hover caption box with index as the passed index
	if (this.Params.showHoverCap == 1) {
		//If hover cap is to be shown.
		//First make it visible.
		setProperty("MovHover", _visible, true);
		//Set its text
		set("MovHover.value", "<p align='center'><font face='"+this.Params.baseFont+"' size='"+this.Params.baseFontSize+"' color='#"+this.Params.baseFontColor+"'><B>"+this.data[index].name+"</B>"+this.Params.hoverCapSepChar+" "+this.formatNumber(this.data[index].value)+"</font></P>");
		//Set its width
		setProperty("MovHover", _width, this.data[index].hoverCapBoxWidth);
		//Now set its X and Y co-ordinates
		setProperty("MovHover", _x, _xmouse);
		//Set its y pos to the current y mouse pos
		setProperty("MovHover", _y, _ymouse);
	}
};
Chart.prototype.removeHoverCap = function() {
	//This function hides the hover caption
	setProperty("MovHover", _visible, false);
};
Chart.prototype.resetPositionHoverCap = function() {
	//This function re-sets the x and y co-ordinate of the Hover Cap Box	
	setProperty("MovHover", _x, _xmouse);
	setProperty("MovHover", _y, _ymouse);
};
Chart.prototype.navigateToUrl = function(index) {
	//This function navigates to a URL when a column is clicked on the chart.
	var linkToNav = this.data[index].link;
	if (linkToNav != undefined) {
		//We determine if a window is to be opened
		var strLink = new String(linkToNav);
		if ((strLink.CharAt(0) == "n" && strLink.CharAt(1) == "-") || (strLink.CharAt(0) == "N" && strLink.CharAt(1) == "-")) {
			//Means we have to open the link in a new window.
			//First we get the exact Link without n:
			finalLink = strLink.slice(2);
			getURL(finalLink, "_blank");
		} else {
			//In the same window
			getURL(linkToNav, "_self");
		}
	}
};
Chart.prototype.renderValueTb = function(index) {
	//This function sets value textbox for a particular pie
	//First check if the value is to be shown or not
	if (this.Params.showValues == 1) {
		//HTML Format the value.
		var displayValue = "<p align='center'><font face='"+this.Params.baseFont+"' size='"+this.Params.baseFontSize+"' color='#"+this.Params.baseFontColor+"'>"+this.data[index].percentValue+"%</font></P>";
		//Now, render it - duplicate the text movie clip and position it accordingly
		duplicateMovieClip("MovText", "MovValueText"+Index, 7001+Index);
		//Set it's x position
		setProperty("MovValueText"+index, _x, this.data[index].valueTbX);
		//Set it's y position
		setProperty("MovValueText"+index, _y, this.data[index].valueTbY);
		//Set its text		
		set("MovValueText"+index+".value", displayValue);
	}
};
Chart.prototype.renderLegend = function() {
	//This function renders the legend box and its properties
	//First check if we have to show the legend box
	if (this.Constants.showLegend == 1) {
		//If it's to be shown, set its properties
		//Its x position
		setProperty("MovLegend", _x, this.Constants.legendBoxX);
		//Its y position
		setProperty("MovLegend", _y, this.Constants.legendBoxY);
		//Its height
		setProperty("MovLegend", _height, this.Constants.legendBoxHeight);
		//Its width
		setProperty("MovLegend", _width, this.Constants.legendBoxWidth);
		//Now, set its color
		var clrLegend = new Color("MovLegend.Bg");
		clrLegend.setRGB(parseInt(this.Params.legendboxbgcolor, 16));
		var clrLegend = new Color("MovLegend.Border");
		clrLegend.setRGB(parseInt(this.Params.legendboxbrdrcolor, 16));
		//Set the initial state of the buttons
		//Set their x and y positions
		setProperty("MovBtnUp", _x, this.Constants.legendBoxX+this.Constants.legendBoxWidth+this.Constants.navBtnSpacingX);
		setProperty("MovBtnDown", _x, this.Constants.legendBoxX+this.Constants.legendBoxWidth+this.Constants.navBtnSpacingX);
		setProperty("MovBtnUp", _y, this.Constants.legendBoxY);
		setProperty("MovBtnDown", _y, this.Constants.legendBoxY+this.Constants.legendBoxHeight);
		//Set thier color
		var clrNav = new Color("MovBtnUp");
		clrNav.setRGB(parseInt(this.Params.navBtnColor, 16));
		var clrNav = new Color("MovBtnDown");
		clrNav.setRGB(parseInt(this.Params.navBtnColor, 16));
		//And, now set the legend title
		var displayName = "<p align='left'><font face='"+this.Params.baseFont+"' size='"+this.Params.baseFontSize+"' color='#"+this.Params.baseFontColor+"'><B>"+this.Params.xAxisName+"</B></font></P>";
		var displayPercent = "<p align='right'><font face='"+this.Params.baseFont+"' size='"+(this.Params.baseFontSize+2)+"' color='#"+this.Params.baseFontColor+"'><B>%</B></font></P>";
		this.createLegendItem(0, this.Constants.legendBoxX+this.Constants.legendItemHorSpacing, this.Constants.legendBoxY+this.Constants.legendItemVerSpacing, this.Constants.legendBoxWidth-this.Constants.legendItemHorSpacing, displayName, displayPercent, "333333");
	} else {
		//Hide the legend box
		setProperty("MovLegend", _visible, false);
		//Hide the buttons too
		setProperty("MovBtnUp", _visible, false);
		setProperty("MovBtnDown", _visible, false);
	}
};
Chart.prototype.createLegendItem = function(legendIndex, legendX, legendY, legendWidth, legendName, legendValue, legendColor) {
	//This function helps us set a particular legend
	if (this.Constants.showLegend == 1) {
		//If we have to show the legend
		//First duplicate it
		duplicateMovieClip("MovLegendItem", "MovLegendItem"+legendIndex, 8000+legendIndex);
		//Set its x and y position
		setProperty("MovLegendItem"+legendIndex, _x, legendX);
		setProperty("MovLegendItem"+legendIndex, _y, legendY);
		setProperty("MovLegendItem"+legendIndex, _width, legendWidth);
		//Now, set the name and value
		set("MovLegendItem"+legendIndex+".name", legendName);
		set("MovLegendItem"+legendIndex+".value", legendValue);
		//Set the color of the square
		var clrLegend = new Color("MovLegendItem"+legendIndex+".Square");
		clrLegend.setRGB(parseInt(legendColor, 16));
	}
};
Chart.prototype.renderLegendItems = function() {
	//This function renders the legend DATA items.
	if (this.Constants.showLegend == 1) {
		for (i=this.Params.currStartIndex; i<=this.Params.currEndIndex; i++) {
			//Calculate the x and y values
			var x = this.Constants.legendBoxX+this.Constants.legendItemHorSpacing;
			var y = this.Constants.legendBoxY+this.Constants.legendItemVerSpacing+(((i+1)-this.Params.currStartIndex)*this.Params.legendItemSpacing)+(((i+1)-this.Params.currStartIndex)*this.Constants.legendItemHeight);
			var width = this.Constants.legendBoxWidth-this.Constants.legendItemHorSpacing;
			var displayName = "<p align='left'><font face='"+this.Params.baseFont+"' size='"+this.Params.baseFontSize+"' color='#"+this.Params.baseFontColor+"'>"+this.data[i].name+"</font></P>";
			var displayValue = "<p align='right'><font face='"+this.Params.baseFont+"' size='"+this.Params.baseFontSize+"' color='#"+this.Params.baseFontColor+"'>"+this.data[i].percentValue+"</font></P>";
			this.createLegendItem(i, x, y, width, displayName, displayValue, this.data[i].color);
		}
	}
};
Chart.prototype.alterButtonState = function() {
	//This function alters the state of the up and down button
	if (this.Constants.showLegend == 1) {
		//The button states will be altered only if showLegend is 1
		//First, alter the state for the up button
		if (this.Params.currStartIndex<2) {
			setProperty("MovBtnUp", _visible, false);
		} else {
			setProperty("MovBtnUp", _visible, true);
		}
		//Now, for the up button
		if (this.Params.currEndIndex<this.Params.num) {
			setProperty("MovBtnDown", _visible, true);
		} else {
			setProperty("MovBtnDown", _visible, false);
		}
	}
};
Chart.prototype.deleteLegend = function() {
	//This function deletes all the currently rendered legend items
	if (this.Constants.showLegend == 1) {
		for (i=this.Params.currStartIndex; i<=this.Params.currEndIndex; i++) {
			setProperty("MovLegendItem"+i, _visible, false);
		}
	}
};
Chart.prototype.createShadow = function() {
	//This function creates the shadow effect for the pie
	for (i=FCChart.Constants.shadowDepth; i>=1; i--) {
		duplicateMovieClip("MovChart", "Shadow"+i, 500+(FCChart.Constants.shadowDepth-i));
		setProperty("Shadow"+i, _y, i+MovChart._y);
		setProperty("Shadow"+i, _yscale, FCChart.Constants.yRadiusScale);
		set("Shadow"+i+".objectIndex", i);
		set("Shadow"+i+".isShadow", true);
	}
};
Chart.prototype.formatNumber = function(number) {
	//This function formats a number in FusionCharts format
	var strNum = number;
	//First, we format the commas if required
	if (this.Params.formatNumber == 1) {
		strNum = _root.Functions.formatCommas(strNum);
	}
	//Now, we append the prefix and the suffix
	strNum = this.Params.numberPrefix+strNum+this.Params.numberSuffix;
	return strNum;
};
//****** LEVELs *******//
//Shadow Pies - 360 to 5000
//Value Textboxes - 7000 to 8000
//Legend Title -  8001
//Legend Items - 8010 - 8xxx
//Main Pie Chart - 10000
//Hover Caption Box - 10001 -- Needs to be at the top
//****** ----- *******//
