Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.177.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418230;
	b=Yq0hTPNlGMMylUR+2kZNsRJg9q9uZcMXN03Sc7sRj5Tk6+U6R1CRQZg3aTnjv/BQgDPK
	 gA1fkK25oaz32KJtTq0ESVLNOc8Kzq3WUS+VCGBunWDyCzR4/yfjvSgbBgKk+dg8d9xuk
	 KF0gW0tgZbCDI+E8AFJ4U4SZS0sOepHv8pHPiLszOwmiLqbIn8GYh6A/hlW72nR2CXCM6
	 TBmedEsSIXy+kFNwAwNfqKmB914xOjZkxTnzr0hTrHQ5yJ8D0p28qQZO4S5GeaUIOGiB2
	 3LzOCMbsskjojcj2X9Um9n0Vd0qnXqMiaFQ1yAf1SIL3tV8GILQmWwlnfH71Mo08WKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418230;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc;
	bh=p0O4Dob8Nz0tqVAlMWVd3dl1D6mKCCoTHhtGipqFs38=;
	b=UP3efTOMbLqHE7X36R4SiY6UZcrj9iTEAEngldz3Tqi24Uk9K4ZAvKWZvHYb7gpDWc30
	 rzbqPiAZSDFFfZMFwoeo/gZFleOlXEdfAHtUfJAPh4kQFhRiOw7EmK1sYO37qeLsQz8eO
	 Mdw5broDOoPyjIfaI9KWpYsgMnRZmRLbpoTFGuPO7PLM7CorH2+NYtuzYgTKxS8PICxQu
	 zfjCHxLFi3t/GEmbzdMmCduBNL4vrYulm4oG+jzZYkLvVhRN8TFm0CIzcqsZUuHAu4rhM
	 8w3i47MS51HMrYR1JAsZzyghV57o/e+xYfQCHjws6DPCxT9BuChfEfNYXz5IeyfxCBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=CrRzKXW2;
	arc=none smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD0EA606A322;
	Fri,  4 Dec 2026 21:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD0EA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=CrRzKXW2
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4JaITn3659581;
	Fri, 4 Dec 2026 21:03:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=corp-2026-11-19; bh=p0O4Dob8Nz0tqVAl
	MWVd3dl1D6mKCCoTHhtGipqFs38=; b=CrRzKXW2BhxVP8GfLjFxhN6WPrZIPTCl
	4j9O2nPpYLCm9Qe5Cutjkpg/7UTBRSVk6zXpee5AKDVf23hZohcGwyhgZsTyLtUC
	50cFB/rcDCxOC9aPgPaGWGnu9YvDW4W4CWME9xKNEpmLc5vHPZpTsLFeT8UKSZNm
	wZ6AXf0GbGcyGRBiEx0GN717LG9IxowgU+WyOKMkRkJmTwmW3VPRn01lKMzXkw87
	3rlydlUxNIAhoVsP3+bH2u9cmNYwYIy//zBS2magas1aNsCTFZYpLovtlkSAwq5S
	Z1KXNu7c4xIhRDGN7jOaE/P7t1S8TrMABk50S8dhYtULOl1m0ei4Wg==
Received: from phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta01.appoci.oracle.com [138.1.114.2])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc3tbg39e-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 04 Dec 2026 21:03:26 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4L0R5a1769105;
	Fri, 4 Dec 2026 21:03:25 GMT
Received: from seeda-dev10.osdevelopmeniad.oraclevcn.com (seeda-dev10.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.251.198])
	by phxpaimrmta01.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTP id 4jc3v6jkh1-1;
	Fri, 04 Dec 2026 21:03:24 +0000 (GMT)
From: Srinivas Eeda <srinivas.eeda@oracle.com>
To: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Daniel Pereira <danielmaraboo@gmail.com>,
        Carlos Bilbao <carlos.bilbao@kernel.org>,
        Avadhut Naik <avadhut.naik@amd.com>, Alex Shi <alexs@kernel.org>,
        Yanteng Si <si.yanteng@linux.dev>, Dongliang Mu <dzm91@hust.edu.cn>,
        Chen-Yu Yeh <chenyou910331@gmail.com>, Weijie Yuan <wy@wyuan.org>,
        Srinivas Eeda <srinivas.eeda@oracle.com>,
        Todd Vierling <todd.vierling@oracle.com>,
        Nick Desaulniers <ndesaulniers@google.com>,
        Will Deacon <will@kernel.org>, workflows@vger.kernel.org,
        linux-doc@vger.kernel.org
Cc: gregkh@linuxfoundation.org
Subject: [PATCH v2] docs: process: Update Oracle's hardware embargo ambassador
Date: Fri,  4 Dec 2026 21:02:16 +0000
Message-ID: <20261204210253.215808-1-srinivas.eeda@oracle.com>
X-Mailer: git-send-email 2.52.1
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 spamscore=0 phishscore=0
 malwarescore=0 mlxlogscore=999 mlxscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612040083
X-Authority-Analysis: v=2.4 cv=CoIq4X4D c=1 sm=1 tr=0 ts=6b132a9e cx=c_pps
 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:117 a=XiAAW1AwiKB2Y8Wsi+sD2Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=x4eqshVgHu-cdnggieHk:22 a=yPCof4ZbAAAA:8
 a=DfNHnWVPAAAA:8 a=8T59DR07AAAA:8 a=20KFwNOVAAAA:8 a=WdWAmf-UlTiPKKh_e94A:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=rjTVMONInIDnV1a_A2c_:22
 a=nH4QB3FtVBqZfhiODIJV:22
X-Proofpoint-ORIG-GUID: fslpPgd2356xCFmlz6z1J56TRiQJ95TA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA4MyBTYWx0ZWRfX+dtRwXtAU2c3
 866mgW8O8uzz0gk2s14AcC+bIGiXFWbNU6grfZKus8k9XXncGBDGP3Yb8YY4CumV2chW2QRUlrP
 bBQwk0yAHsI7Cd+N7aSuyqSnhLUOrkJAXTcWVlbkXLhKdeJRJiyu
X-Proofpoint-GUID: fslpPgd2356xCFmlz6z1J56TRiQJ95TA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA4MyBTYWx0ZWRfX7AHdszbxPuZT
 x2tT/4LIxN7vxjEYpqk7xMIS0OG5AUANR9cSBQBlpMtvaSUBOoF0RgZVEX6vS/xU1Dfr1zHTc7B
 nQbK6pQQZj6TkSvFULhJIdWgxD2LJOIcI0Id5ztYMnfri9rq5OLVp8GLpAJHWSd9Iea3rKCdlXR
 OY7SGGSBeEvUopL62F1IwEEc+CvXzslpdytuUe9cWplX2EFdodUGAAkh1plgHVpIEMLOWQeE+GE
 e48+7BSdAUdwfCwb/bLvvUYy82NbBLjPR8xHkDFeDfjvAu38oPxqh2V6uhLQTTm0+hYomhJ/JEb
 xhljf7Y9ToDyLxebn2J+DplS6ec8Krq3U9c6FmkW5agH5cKoLA9UqEugqSQjlFTEuuMtULtLYm7
 uxAtuSg0DPcMvQ1CHDn5j03nBmvfCVJHuDQNTFfb86eu/InKS5M2js/GZWBpMgDte4hGgJEI5Zy
 hmsTvy89OIBEGvWS8ug==

Unfortunately Konrad Rzeszutek Wilk has left Oracle. Nominating
Todd Vierling as it's ambassador for the embargoed hardware issues
process.

Signed-off-by: Todd Vierling <todd.vierling@oracle.com>
Signed-off-by: Srinivas Eeda <srinivas.eeda@oracle.com>
---
v1 -> v2: got Todd's signed-off-by
---
 Documentation/process/embargoed-hardware-issues.rst             | 2 +-
 .../translations/pt_BR/process/embargoed-hardware-issues.rst    | 2 +-
 .../translations/sp_SP/process/embargoed-hardware-issues.rst    | 2 +-
 .../translations/zh_CN/process/embargoed-hardware-issues.rst    | 2 +-
 .../translations/zh_TW/process/embargoed-hardware-issues.rst    | 2 +-
 5 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/Documentation/process/embargoed-hardware-issues.rst b/Documentation/process/embargoed-hardware-issues.rst
index 2c244a6d1463..d57f707b76f9 100644
--- a/Documentation/process/embargoed-hardware-issues.rst
+++ b/Documentation/process/embargoed-hardware-issues.rst
@@ -302,7 +302,7 @@ an involved disclosed party. The current ambassadors list:
 
   Canonical	John Johansen <john.johansen@canonical.com>
   Debian	Ben Hutchings <ben@decadent.org.uk>
-  Oracle	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
+  Oracle	Todd Vierling <todd.vierling@oracle.com>
   Red Hat	Josh Poimboeuf <jpoimboe@redhat.com>
   SUSE		Jiri Kosina <jkosina@suse.cz>
 
diff --git a/Documentation/translations/pt_BR/process/embargoed-hardware-issues.rst b/Documentation/translations/pt_BR/process/embargoed-hardware-issues.rst
index ae1fda0880cc..0ee2ce6c03c2 100644
--- a/Documentation/translations/pt_BR/process/embargoed-hardware-issues.rst
+++ b/Documentation/translations/pt_BR/process/embargoed-hardware-issues.rst
@@ -306,7 +306,7 @@ A lista atual de embaixadores:
 
   Canonical     John Johansen <john.johansen@canonical.com>
   Debian        Ben Hutchings <ben@decadent.org.uk>
-  Oracle        Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
+  Oracle        Todd Vierling <todd.vierling@oracle.com>
   Red Hat       Josh Poimboeuf <jpoimboe@redhat.com>
   SUSE          Jiri Kosina <jkosina@suse.cz>
 
diff --git a/Documentation/translations/sp_SP/process/embargoed-hardware-issues.rst b/Documentation/translations/sp_SP/process/embargoed-hardware-issues.rst
index 7d4d694967c7..0888b00a5685 100644
--- a/Documentation/translations/sp_SP/process/embargoed-hardware-issues.rst
+++ b/Documentation/translations/sp_SP/process/embargoed-hardware-issues.rst
@@ -281,7 +281,7 @@ revelada involucrada. La lista de embajadores actuales:
 
   Canonical	John Johansen <john.johansen@canonical.com>
   Debian	Ben Hutchings <ben@decadent.org.uk>
-  Oracle	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
+  Oracle	Todd Vierling <todd.vierling@oracle.com>
   Red Hat	Josh Poimboeuf <jpoimboe@redhat.com>
   SUSE		Jiri Kosina <jkosina@suse.cz>
 
diff --git a/Documentation/translations/zh_CN/process/embargoed-hardware-issues.rst b/Documentation/translations/zh_CN/process/embargoed-hardware-issues.rst
index c90ecb557811..31802261ed07 100644
--- a/Documentation/translations/zh_CN/process/embargoed-hardware-issues.rst
+++ b/Documentation/translations/zh_CN/process/embargoed-hardware-issues.rst
@@ -185,7 +185,7 @@ CVE分配
 
   Canonical	John Johansen <john.johansen@canonical.com>
   Debian	Ben Hutchings <ben@decadent.org.uk>
-  Oracle	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
+  Oracle	Todd Vierling <todd.vierling@oracle.com>
   Red Hat	Josh Poimboeuf <jpoimboe@redhat.com>
   SUSE		Jiri Kosina <jkosina@suse.cz>
 
diff --git a/Documentation/translations/zh_TW/process/embargoed-hardware-issues.rst b/Documentation/translations/zh_TW/process/embargoed-hardware-issues.rst
index 611247c816f4..5c17fa70af5e 100644
--- a/Documentation/translations/zh_TW/process/embargoed-hardware-issues.rst
+++ b/Documentation/translations/zh_TW/process/embargoed-hardware-issues.rst
@@ -222,7 +222,7 @@ CVE分配
 
   Canonical	John Johansen <john.johansen@canonical.com>
   Debian	Ben Hutchings <ben@decadent.org.uk>
-  Oracle	Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
+  Oracle	Todd Vierling <todd.vierling@oracle.com>
   Red Hat	Josh Poimboeuf <jpoimboe@redhat.com>
   SUSE		Jiri Kosina <jkosina@suse.cz>
 
-- 
2.52.1

