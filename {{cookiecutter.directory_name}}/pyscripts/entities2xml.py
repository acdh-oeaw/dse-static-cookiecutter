import glob
import os

import lxml.etree as ET
from acdh_tei_pyutils.tei import TeiReader
from acdh_tei_pyutils.utils import get_xmlid

print("saving entities as individual xml files")

files = glob.glob("./data/indices/list*.xml")
html_dir = "html"


for x in files:
    doc = TeiReader(x)
    for ent in doc.any_xpath(".//tei:body//tei:*[@xml:id]"):
        file_name = os.path.join(html_dir, f"{get_xmlid(ent)}.xml")
        ET.indent(ent, space="    ")
        ET.ElementTree(ent).write(
            file_name,
            encoding="UTF-8",
            xml_declaration=True,
            pretty_print=True,
        )
