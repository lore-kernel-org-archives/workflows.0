Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.165.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796282438;
	b=bqA+rg/PS5HFn2o5MeEorqQ89G3gFl8a+wXQdww8aYBA239KyS2zt/FrWBDPDgDat9Vj
	 UP6LpUsESJyaIoCGxw5EvbmZv//RNSJl61klEJbNNCNKJgRsKPEFj95tSj0sr+PDDupDe
	 2lOPrkZucXsjAXOamqSjjgIkO8qG3YaKkSipAtutd3eIt0IZPD/ZzQQYfuT6gCMrr1wS7
	 UNierrrWkOHr9PnLtUvsi+08fE/XQKJpdHzkhKUWaQ1LHCaj0s4kYcXcnrIZfkZMf729r
	 apG/agphqriIqh4FedaiggzE0PNq7q0NqWJj+KVILq2wQFtrQUtn1Lhq+tSN1yDw9Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282438;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Reinject:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID;
	bh=7sUflCIIrQ+xHytV09ByqD+IGhs9FEDoPdZnesJL6Kc=;
	b=AqEcuLXkDd06NFSAONqI1k9ilGhEs19ABmuoqL/IOU4FeIj3/8Cgs2kKuboLE9mHXTtZ
	 wncSf6NEyuEzAYUGDDnS3vCAt0lMQusEUu2nZR8dsVXATIBfLvv3/gPkTsfne84TaBAcJ
	 gXHl9WZPR2WegLmZG6yqoOZY2UOnUQZKtqQbbtQ8H04Tcpw/JxuOyxpbAWdH8xH1KRMV0
	 r4X4LWP58UNI5p2uKgr1WcjtYaCNoSXiOmYlQvDP+z4PcV5CE4A3K1V8myXHXvEdvdfew
	 uZEKFSEEyDZUxMj1FL5mWiHPkJXtSQZX2J/3LmAql+CXvqSZSeddNVSBpKVUwFXpWwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=wJ7OHW0C;
	arc=none smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF19A606A33B;
	Thu,  3 Dec 2026 07:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF19A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=wJ7OHW0C
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2KeCcU1267659;
	Thu, 3 Dec 2026 07:20:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=corp-2026-11-19; bh=7sUflCIIrQ+xHytV
	09ByqD+IGhs9FEDoPdZnesJL6Kc=; b=wJ7OHW0C+8qb9uayMxwWXI/u20sH/2L/
	7cBHXLXaNkE6mbN4ZUq20jknXiMjTzmby2THR6hZ23LxmMsiWLMcNn/sjiuvk0nK
	rWv5bloqH0q8RWb9Bo+fHTt21ujqfh6RLZPeQNcrTnVYTYG8KhFbIxPYn0QAzOJR
	rxEq10kwrSZ/yQZdXRnIwq7Rao/kr1U/opBkjCwd7tbSVuMdGIWpVDeUAA6yuJoC
	a3PE1RA3H4cihmw2mQZzFehgn6cSjXUp//jIBFpoQ0CJsiukLsDy5VVGeZWXpV+i
	0UWSTQXYgsgG+gYhc+mFX6MjSTvhznmmlwtKKgCbq/fh/xYd9ORwRQ==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4ja82aj9bd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Thu, 03 Dec 2026 07:20:03 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36inO33193157;
	Thu, 3 Dec 2026 07:20:02 GMT
Received: from seeda-dev10.osdevelopmeniad.oraclevcn.com (seeda-dev10.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.251.198])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id 4jb06e7kf3-1;
	Thu, 03 Dec 2026 07:20:02 +0000 (GMT)
From: Srinivas Eeda <srinivas.eeda@oracle.com>
To: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Daniel Pereira <danielmaraboo@gmail.com>,
        Carlos Bilbao <carlos.bilbao@kernel.org>,
        Avadhut Naik <avadhut.naik@amd.com>, Alex Shi <alexs@kernel.org>,
        Yanteng Si <si.yanteng@linux.dev>, Dongliang Mu <dzm91@hust.edu.cn>,
        Chen-Yu Yeh <chenyou910331@gmail.com>, Weijie Yuan <wy@wyuan.org>,
        Srinivas Eeda <srinivas.eeda@oracle.com>,
        Nick Desaulniers <ndesaulniers@google.com>,
        Will Deacon <will@kernel.org>, workflows@vger.kernel.org,
        linux-doc@vger.kernel.org
Cc: gregkh@linuxfoundation.org
Subject: [PATCH] docs: process: Update Oracle's hardware embargo ambassador
Date: Thu,  3 Dec 2026 07:19:21 +0000
Message-ID: <20261203072001.97054-1-srinivas.eeda@oracle.com>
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
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 spamscore=0 mlxlogscore=999 suspectscore=0 phishscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 bulkscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2611040001 definitions=main-2612030028
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyOSBTYWx0ZWRfX7X9hKnYS0v69
 7mGUWKsI645rFvkfX77MOkhUjmVXidSdTZr3NkJzWgfgpq5R42txOrfKmboeT1L/iZC4e70D/xs
 2H9RnwN3n6aYHSJ82U0Yq6hn/qyNNMtMKZTiQydT+4YcuWwOyAp/
X-Authority-Analysis: v=2.4 cv=YLUKWhGx c=1 sm=1 tr=0 ts=6b111823 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=x0eKOSpe3m1H3M0S9YoZ:22 a=yPCof4ZbAAAA:8
 a=DfNHnWVPAAAA:8 a=8T59DR07AAAA:8 a=20KFwNOVAAAA:8 a=WdWAmf-UlTiPKKh_e94A:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=rjTVMONInIDnV1a_A2c_:22
 a=nH4QB3FtVBqZfhiODIJV:22 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22
 cc=ntf awl=host:12101
X-Proofpoint-ORIG-GUID: VpGByFxSFLuQtGvq0BhLmhM-e9GPXfZ5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyOSBTYWx0ZWRfXzz0VKr48t7Dw
 cYK5r1DbvS1H/a0jr2XGRLyZl7wSSFZeUL0Z/7oVo/Erue8ZPHEe6CWjFbJ2vmVZYVuyLRMvJBO
 FbMkPlpn1DbjpEMVf0zYzqAuAAQnwQMRkJ/yqBL3bRUvzXN75Gf87CQ3njcG7eRKuACD8jlNoXx
 NK4cV/DqfZOa2LNxl1pdlycVFZ20qsN0wQDbJ/G1B0PrQsNy8gf9tH0L6iIqFITYzpGj70CCMRQ
 kM2Y+DNJkMvoytviQM4Ypvr6qsU85ZXxGQXBlNK6GSyF5fEdCOWzZ63dwRsQH9EPLMLOPMTOlN+
 iQEtlF6L+sHszRxntrz9EPt5mcOJLTDZFJO7Dj8ibEaiM3uN5fteAK52Ok5t5ml9yPQWwbEOIhX
 JK3z/Bm5r9/U32a+D0Bd8Ip206AeiiZW5CxtsmcNrTtIiIVwoQuoaioRpVQtAcNWbIWnXReHmOA
 H0ehvNmzwUV7UC/WQUNsET8q5VoZdYBC6D5ZMuZs=
X-Proofpoint-GUID: VpGByFxSFLuQtGvq0BhLmhM-e9GPXfZ5

Unfortunately Konrad Rzeszutek Wilk has left Oracle. Nominating
Todd Vierling as it's ambassador for the embargoed hardware issues
process.

Signed-off-by: Srinivas Eeda <srinivas.eeda@oracle.com>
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

