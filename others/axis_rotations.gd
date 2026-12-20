extends Control


var _names: PackedStringArray = [
	"+X", "-X", "+Y", "-Y", "+Z", "-Z"
]
var _hold = "±H"
var _get = {
	"+X" : [ 0, 1], "-X" : [ 0, -1],
	"+Y" : [ 1, 1], "-Y" : [ 1, -1],
	"+Z" : [-1, 1], "-Z" : [-1, -1],
	"±H" : [] #Hold : Phép quay 0 / Giữ nguyên 
}
