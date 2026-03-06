rollout RandomEdgeExtrude "Random Edge Extrude" width:220
(
    group "Height"
    (
        spinner spnHeightMin "Min:" range:[-1000,1000,0] type:#float fieldwidth:60
        spinner spnHeightMax "Max:" range:[-1000,1000,10] type:#float fieldwidth:60
    )
    group "Width"
    (
        spinner spnWidthMin "Min:" range:[0,1000,0] type:#float fieldwidth:60
        spinner spnWidthMax "Max:" range:[0,1000,5] type:#float fieldwidth:60
    )
    label lblStatus "Ready" align:#center
    button btnApply "Apply Random Extrude" width:200

    on btnApply pressed do
    (
        local obj = selection[1]
        if obj == undefined then
        (
            lblStatus.text = "No object selected!"
        )
        else if (classof obj) != Editable_Poly then
        (
            lblStatus.text = "Not an Editable Poly!"
        )
        else
        (
            local selectedEdges = polyop.getEdgeSelection obj
            local edgeArray = #{} as array
            for i = 1 to (polyop.getNumEdges obj) do
                if selectedEdges[i] then append edgeArray i

            if edgeArray.count == 0 then
            (
                lblStatus.text = "No edges selected!"
            )
            else
            (
                theHold.Begin()
                subObjectLevel = 2
                for edgeIndex in edgeArray do
                (
                    obj.EditablePoly.SetSelection #Edge #{edgeIndex}
                    obj.edgeExtrudeHeight = random spnHeightMin.value spnHeightMax.value
                    obj.edgeExtrudeWidth = random spnWidthMin.value spnWidthMax.value
                    obj.EditablePoly.buttonOp #Extrude
                )
                polyop.setEdgeSelection obj selectedEdges
                theHold.Accept "Random Edge Extrude"
                redrawViews()
                lblStatus.text = "Done! " + edgeArray.count as string + " edges."
            )
        )
    )
)

createdialog RandomEdgeExtrude