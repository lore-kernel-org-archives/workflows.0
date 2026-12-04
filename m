Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796417670;
	b=fqufavYX0OdPrpZqq5DQoaP9THv8t+bZUYsotRpTRCiMSAwIWn7mlne63yai485ThBfk
	 4eUJt4tt3BrfG+iZyJTDFuCDJwO3am+V6Kq25c9WcQ37pfesTLp4k0fb9JJhcddU2kikB
	 cLd2MraMNfggnkrccDlzQbeKI52fkkAjWCWrIBspgK6xC7lMLeQPxqvHpSAYLV7WEPBrH
	 A4fwxShjAm0MMHfyo51FCjc+1m8iLMAy7BuaXJu3S987b+6VvHlDnF/ZCJuFZkyLJgxwi
	 jS/W+rmPHxFMnFQ/4Gthd+q1HkR1ZGlkkQAXHHpI1DotMqMOr/Q96TmUH5NZZkium+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417670;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID;
	bh=cGJh8aHPaQRb3ruDr56+1Z5nmGfrk4NWtT36qp7p1/s=;
	b=DnACb9jSDCLv1lhzhQ6REc5UE0QFFBookBIsK8eiCozAIvXg4s96GAY7zFIa8FHVi7qQ
	 4x1FuoHNQvme3m4y8+3MC6zBOghsVK59DF+we8iFHp5RC7acSQ1hHTV8ww9AoF6oiIKaJ
	 aR4883H2verbLpOMzuik6xYtz/rn4WSSEUgS0M6ySnu382Tx/qOjn01kSzP4GwhwDN9g5
	 oA5d9Um/jX8tT1jB+ZIVtCUSSB4gNZI8tJC5qmXV+i086cZW+jOaf+FBtvZG1k0zuoHbp
	 3KxKwBrpFDV9ulZCC+HfG5ZRoN31sv7IHXuGCaTpcuacE+AiR/ig1tnNKsDyDbhW2TA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=A2bGe+SQ;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=ERzHyDRR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1817606A336;
	Fri,  4 Dec 2026 20:54:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1817606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=A2bGe+SQ;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=ERzHyDRR
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4Ja3Ga421442;
	Fri, 4 Dec 2026 20:53:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=cGJh8aHPaQRb3ruDr56+1Z5nmGfrk4NWtT36qp7p1/s=; b=
	A2bGe+SQSo4Hll2PRBSNeydsYJNXUwOqSoP0PhztcxblHT86O0tTWgT7sAATCyNR
	IMIR9/DG+hkp0OjAKGsJQ0K15y43HZuKdgtoTcW9givTjAm4aO8tQzCNJwcfHBeh
	rrL6oH82umEpdc5cg/DnKlREbC5V/qDyl3hpjj3eVrF38kIDYMbozREs/DDoehdP
	071Bo6aNNw7aeJU75UkoAnQs+7zLYI0keeDn/H2fNoCbMazSxrtKxKHXdUxnn9BC
	Rir76/5qBml5QaukuwpP5E25Iphil7bfyNDlMddS0p235Oy8dire3WhA+59Ruf9O
	1uhpSafbkfg7aDiGYEd3IQ==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc3te0372-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Fri, 04 Dec 2026 20:53:55 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4Je04b491041;
	Fri, 4 Dec 2026 20:53:54 GMT
Received: from mw6pr02cu001.outbound.protection.outlook.com (mail-westus2azon11012068.outbound.protection.outlook.com [52.101.48.68])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jc3vha50r-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Fri, 04 Dec 2026 20:53:54 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m07mBuDIMu/+SV71ddBeYoDcEym5hlwBogK+Q7rwM1gqBzBgwjea64FtBtU2vij8eUDjyRnUyHbrrlcjTdQtESSIvfMjwHM808pUdCSwLEp84eQtlM2swjizK1TLUrMEPI4kuiuhenQgbYl75jWcqBKYmVW9OHmTjm96JymgicCB6eq68jL3hQ65hzGddc7gR/THE7mQ8aHzdjPF2MkTPDG0QraDgvaErIBj/jS95QqTCYnKMSMHu36g2So9KmJ3CxHcQjWINMEjwXKOdOT3qH3PN9PACxxwMji0iIGPD64l8yp+A8mYTAd5qYBglnrPQREIjO+s2elooGbLInnUJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cGJh8aHPaQRb3ruDr56+1Z5nmGfrk4NWtT36qp7p1/s=;
 b=JZp23+kgmaMf5v5B+TOkukzWooVHHIgFYrleywDuPl0irCmzRQdIdjANSYBs0LEuCMt47R7ykckGpsmdZr1ThVabgBnp3tPZy6AAlYVXdR3htpV3qXfxVFZBzU9trBV2zwzEXeLqhcMyjU4oYRIOtxVMeD9Im9xG8BXWJfLu04/cc3UpHrAe+2X9CjN4zlGA+EfDWwZIWtZCBZClEoa1+v4OGb2vt5IaVqJ9teHzg0kqZXYsFkaXtVIPOKyteB7OrQgym0xWCuMer/+CaKTp5bFlCZw5sdZUHdJiIQbjb7Ec8dK4aF24gdHAkfarURUy7WUi4usMUXwMWgeokOpZwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cGJh8aHPaQRb3ruDr56+1Z5nmGfrk4NWtT36qp7p1/s=;
 b=ERzHyDRR/WiFFA+pkp3voucqiMfmRx07ZwlK2CTxwxOFNXLY8KUTdtTD8lGJgid5UAdoMjkqJYKYdP5JL7lhKC7JkeJWOzpVuKzHoDvvRmOKcNUs3mX6vl+gvh7ou/ZinnmRs2pRanSyju3eWq2ZMGOFB5W1eOZs0+jS/9rnmo4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from DM3PPFA35BF3976.namprd10.prod.outlook.com
 (2603:10b6:f:fc00::c3c) by SJ0PR10MB5664.namprd10.prod.outlook.com
 (2603:10b6:a03:3e2::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 20:53:50 +0000
Received: from DM3PPFA35BF3976.namprd10.prod.outlook.com
 ([fe80::ada6:3d1a:9496:bada]) by DM3PPFA35BF3976.namprd10.prod.outlook.com
 ([fe80::ada6:3d1a:9496:bada%2]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 20:53:50 +0000
Message-ID: <aaaed0dc-7175-4a67-b6aa-89d355f4caa5@oracle.com>
Date: Fri, 4 Dec 2026 12:53:50 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] docs: process: Update Oracle's hardware embargo
 ambassador
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Daniel Pereira <danielmaraboo@gmail.com>,
        Carlos Bilbao <carlos.bilbao@kernel.org>,
        Avadhut Naik
 <avadhut.naik@amd.com>, Alex Shi <alexs@kernel.org>,
        Yanteng Si <si.yanteng@linux.dev>, Dongliang Mu <dzm91@hust.edu.cn>,
        Chen-Yu Yeh <chenyou910331@gmail.com>, Weijie Yuan <wy@wyuan.org>,
        Nick Desaulniers <ndesaulniers@google.com>,
        Will Deacon <will@kernel.org>, workflows@vger.kernel.org,
        linux-doc@vger.kernel.org, todd.vierling@oracle.com
References: <20261203072001.97054-1-srinivas.eeda@oracle.com>
 <2026120327-prudishly-marbled-5ff8@gregkh>
Content-Language: en-US
From: Srinivas Eeda <srinivas.eeda@oracle.com>
In-Reply-To: <2026120327-prudishly-marbled-5ff8@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR13CA0106.namprd13.prod.outlook.com
 (2603:10b6:a03:2c5::21) To DM3PPFA35BF3976.namprd10.prod.outlook.com
 (2603:10b6:f:fc00::c3c)
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM3PPFA35BF3976:EE_|SJ0PR10MB5664:EE_
X-MS-Office365-Filtering-Correlation-Id: 093999a0-d3d3-4017-5d32-08df5248b2f2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|4143699003|22082099003|18002099003|10067099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	tRfcxUf1H390LWNUnONsPzBvtT2K/vGCauPd5p3K2mjy4GrF57aMplsnZNRW5HHT3wbLzhIfVOKx3iKz9WAJSccsygkJYByMBAcd1IENVje5w04xMq2dioAZxRrL5HQbxYf+Xa4xvFXkZT2YdqbLHJwXie3R4czbP/FAEBjl5FzerZejROPQ4R63ekn3bFKhE/sR961U0V4bjHPctfM1J338G+xMnKsNL2CE3Y3IIcxYt9X3MqtPLAvT94urFzaXFdfuyq4IrrJKIvV6IlpSoeEwk8CY1m6iyxbockIesZNk/xsT4WODLlsJyhNsFFY+z2l0w1/Hy8aSljtp0dMkmVFi7PfEJHGtqB4iCVry1gZaXP0zUCnjiDBPQ0uAfWapMpSmKETjZlUz4oQ5Bnecl6kxTVNcDuOef5SV8ciDRWV1soVVK6Axt1iiwZVNIOfjw1fTeV2w3nnw4nyIUtGpwLBEZvgf3xL/Z5kAQaVLB3QE93cder15nYLZqFdep/rRNbJRAEXgLUQABAPBdAud6uMdRkNnUP0G3BSY2e0rNvPxDRNmfk+gaSAezEclpVDR6LsElF5Iy5DJJVnA4tDLZE8lluY5KIkQuM6ftiwdzGWfEdxlR9TDPC/fFjbBYhogX6ytQ11dF8HdtsPglfHE0sZHryzUXVTMGjUY5PUJ9RU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM3PPFA35BF3976.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UUlNZUZ6SHdGUTZ2QldwMVRhM3pOZGNxSzlVUVB2Sm1DWXltTTUvY2daU2VE?=
 =?utf-8?B?K29uTWJ1MFV6VWJ6YXAvdkJNMGMzQWkwaS9VM2FlcmlNNXdYN3l4bXREOUFJ?=
 =?utf-8?B?WGhFQXpoZGN1MllraDBwajJmSUNSeEhPYjlOUmJyNFpJb3J1V0tMSnlhazM1?=
 =?utf-8?B?OW9OalhjdCs3cVlpSTQ4bjd0MHovMGZqanp5dDVUVS9XWGF3SHFyamg5OW4v?=
 =?utf-8?B?VXpCVnkwQmZDOWhQQVhsYlRseU5EektTSEd0b0JsODNNMEVVQzhBaUxVTjNN?=
 =?utf-8?B?SVNzTERpRkxna0NrRlBidUhkaFpoK0FwUmt6eTEvWm5iL2NvamR3OHYyVXJF?=
 =?utf-8?B?Q25WMzVpRkJmUlJFWHNWdlhkNksrVkJKamVuVEIyTG5mZkpzeHNQdFByYUVK?=
 =?utf-8?B?QTgzZWF2MHdSQS8rbHBnWFBYdzBQM3RZTGtuYnJtU1JqaTNLdmZtaEdyTGdi?=
 =?utf-8?B?OUV1NHREZXpDNG8wZ3hpM0c3aXdJVDVtZEFjbU1rYkhUa2xVb3dBYUVWZzZv?=
 =?utf-8?B?c2YwaDNabXdsekFlK3ZWT3NRaUZWUDh5SEJRUkR3dGNtOWs4VUJnQlhUUk1P?=
 =?utf-8?B?a2ZubGpNc0l1NE9iV0pRcEMzckNRNlV5V0pBWk94UUpsc2RpM2htNFF3T2Jt?=
 =?utf-8?B?K0FyR2VDUGlkdGFsNHhFR1NGc29qOFdOZTFaMHk2ZnpzM0taZnVXZmlJbkhY?=
 =?utf-8?B?RnBSSVZMMFNiZFdJUzZoSEJKakUxaTgvNnBhNEJHR0YyZ2hicTFBUlhPemtX?=
 =?utf-8?B?OGN0WHp4NE5HQTlZazdZTDg0OUFIWWFtZnBPaXhKeEhYb3dPZWhBcXpOb1lK?=
 =?utf-8?B?MzRVQTMxZ1pHRmxRU2xKSmFWZEVNOTd4d1N4NEdSYWF3ZWk0RzFZbXh0MXNl?=
 =?utf-8?B?STJBWDZEUCtHUXZJQThwMkpDbDNiOXB5SzhIcXZ6czdDNWd2OE4rQ3NpNFJ0?=
 =?utf-8?B?N1RORXo3YVhPUWYvUWhlQWh4WE15Y0pOdTVCSFV0cjNndmRYeUx3aTlvWkpF?=
 =?utf-8?B?NGl4N1kveXF4YTJuTFY4bmczYnljd294RlZQQXQzTGw0QVAzdURDWGxWZDYy?=
 =?utf-8?B?QmhFSHUzL1k5L1ZUQS83RUUwbGRyOGNabUpCZ3NwQzFGNFJlNFJaMkZSWE9i?=
 =?utf-8?B?OTQwaEVCMDlEOW9KRkFoejZEZkVhUnpnRTJITmE5YVNpTTVwY3hXZlNyS0lE?=
 =?utf-8?B?RC81SUZZT05UZTZOR0s3bWFKR2hHbmI2bUxPblZCU0EzdGNNWCt3ZlRmeWJt?=
 =?utf-8?B?ckRDc0lyZmhJL0VyajhQVnh5NDc0ckwxZjU0R3NyTk83RFRoMlNGTXU0NTdr?=
 =?utf-8?B?aVhDdDNuRk5Sbjk3U2ViQ0VxNFRQcVRKejJTcFFCcXoyWnNZbCt3elZmMUJV?=
 =?utf-8?B?Q2pkaWpkNm5sM1ZCTitYaWtFdXRKZWFpODdCZ1E3cXZZdEVpVXFWNkVxL1Jm?=
 =?utf-8?B?b2dSTHBqQ2FoNWxJOFR6RTc3NUR5WTVrZW1KcWZrSldDcUZvOUVyU1V1R1dj?=
 =?utf-8?B?YVdqczQ1M203MDFQUHVrTlI5S0dZd2NyWnd5aGFjUVVpQWxNVVI3a1ptZUZB?=
 =?utf-8?B?WGh3Qm5NK0laSTMzbzR0RjBMcjAxMVdkUFVwS2dPTFQ0by9uUnloeVdJZENs?=
 =?utf-8?B?K1RiQVU3ZU94bWVRQWUwUzVtM1V5N1hXM3NOeTB0NmMrZXFGeFY4bklVREVH?=
 =?utf-8?B?NDFjTk5TeTVNL1AvNjZFM1YyRFVTU0l1Yk9HRzlYQVpkVmVsbnBpNitGRmVU?=
 =?utf-8?B?S0hxbkVwMkttR2MvQS9KQnA0UVFhYkVYYTRUWlNZTmxZNU5LN0xOQXI3cTEx?=
 =?utf-8?B?cnhMNFBJbzg4QmpJRjd6MUo4TS9YSEFRaDQvZld1eldmVzA4TGRGQjBHSW42?=
 =?utf-8?B?a1FOTnM2K1BCclpJTno3Mi8xMUJiMHZYN2VSN2FRai94dFBtNUNVaStoNHZK?=
 =?utf-8?B?c0I3SnI5ODFGVWNpSzR4aWMxbHBNOHAyV3Z6L3o3eTM5M0l4S1NCaVNGT3Bt?=
 =?utf-8?B?ZmhVcHF0WVdOeW10c2EvbGVGUFZhS1V4MExWRUd6UG4xRXdQbFVDU2dybjBo?=
 =?utf-8?B?NGg1OHp4Sk1BWFBRVWczL2ZLTURKcVJQcnFZVGJWZ1B6bVJOL2M1bndDMGVp?=
 =?utf-8?B?endZT1dNenkxK01telVNQWMzMVkySHYwVU0vQ0xiNnF0KzZPSUxsaklDSlB5?=
 =?utf-8?B?VGMrMGlMNGFDTjYwMityV2JpNmhxenpsK2NOUnk4d3BneDBBa2UwVXZFbU8y?=
 =?utf-8?B?NTByYzZsS0ZnblVuZ2JpQ3hyaWg2ZnR1YSsxZTFOU0toa1FDTnFNSlZEQW9L?=
 =?utf-8?B?eWZJTjZuYmZDQlp4UmlTWjFsZktzMGpidG4yUXNER0FpL3FkaStwUkVJamVM?=
 =?utf-8?Q?DLIYePgveqC6hoRw=3D?=
X-Exchange-RoutingPolicyChecked:
	NZ8uJW4NAo7xO20c7axfJ1D3EScS1HTGPLH7BkqsY6TgEYO0EmQ48vXP1VkZ1Z5r95Ywg0vwIcIZTnaT3fP/3ERsDbS63wOl5QP0Cncde+MDkusvoQ4TOnyNdQhxFp9Ab1E6XDoNVLPJ5/f0eNpBa3u1E+5BQFLSoLFjUZsrcJt95ZWzGKExp0mPBzEGRNPuYbWd7jcMNOTLE1nu49c3o9K0ngU/JEzrgJJVVffUHd2OLI/ImdSh8HwinTXxLl0Ikt4ckIDd+Ai122CTNDvEqzlLIBniB70jopP2LTCemACCmEfKrYnz1If1mbxnvV8fpTfAXj4sPBEb+AkKNHD7jQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	YUUGzm/ndiuDifE7qiGyM96FzTyAHqlrp1+7cB5tWkIX97Rwz3CTCHpuVX/aqFQfq6kYMUushU4DnoaO9iuAZlQMzqTWdcOBPobQExB/JUFl+vH11HmU0tBQ8JGdWJ7fVcBB6juDBVaVsU1aKn8VbepGUSuyvrevSsQ4mx+YhdtuBRW0Z93ek+XaG3iBInm4QbfFh54ZOYnNKbt6qiavkFmn2d86LWZ300A9mCLlqM7YWCkilbZPjKOtfpGfKPzvQFFkex7qQ/9IO/9jvxxi/qtmPW6/xo3QI46cXBgfSoShaIPNWrbhK7eq09b0f1JUMNCFnSRAmGzkuce3embw5kvYHY0xY3TUohn/XI8OyrlDkz8Popn0drNMZtcgJdvpH29npIEmE5zZzLUvy6NXzfv74MUl5KjVcA79Hxpoy6FsqQ8tNGCm7q6blED1lpzzCAT1jjZRLG8WrPfdXV9RWiIt18muKPUsr0x2jOghV61Top3mW3r6+wmkZAcs3xLFvsLgJERUxWTxfSqqmYZmnOMnddjPNDJ0G1C4F4ZPHk5L9uxwg/nYlpIJfMfr5B1J6BaUCpZ3X1HiVclZLuwTJMyYqdGIYgc6joIj8Ac1BZk=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 093999a0-d3d3-4017-5d32-08df5248b2f2
X-MS-Exchange-CrossTenant-AuthSource: DM3PPFA35BF3976.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 20:53:50.5923
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9e0bXWwl7IHdOIEbfuGdZzkS71oek8V3BjVDUcwdyDuTKjCYIZS5eQj5Jw90vtGXdTt7ffTNcGfk0cafeUxCbXgOgxyi1RFctkOxR/ag664=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR10MB5664
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 adultscore=0 spamscore=0 bulkscore=0 mlxscore=0 phishscore=0 malwarescore=0
 lowpriorityscore=0 suspectscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612040083
X-Authority-Analysis: v=2.4 cv=XeEcX455 c=1 sm=1 tr=0 ts=6b132863 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=3I1J8UUJPc9JN9BFgKH3:22 a=yPCof4ZbAAAA:8
 a=8mO-41VeKdRSnQ-AZl4A:9 a=QEXdDO2ut3YA:10 a=Qzt0FRFQUfIA:10
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12101
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA4MyBTYWx0ZWRfX8V/LywMGwA/L
 U26oC1BjocFco+e9qdp3DGZ5OW17bnMrj0JQovAIcqu+HreJBPrz5JMmyCWzn8F/Ra8mwb3uD7W
 jiyEb2AHcRSrLZXzppNrb6uZWzc/qxhK+pXFLoJSvQyXZ9C+lTgbszdvHM59p+mW/ADZl3dLqGZ
 sOnQyQDF0Vh/ZpJNVm/S0gthPppSlF7PUw49AMQM4YYtTOr38MR+Q2cnSPUEb8fnkWop98JFy5E
 gP5J7ioL8u7fRIiC5Abw7u37aa2pyTlI6Aaf5Nems0gr/w6fLWYXOckLHfEPM1HBLAfjr0MNR0r
 7xexXQTJteBfs4rUFZ+cZJP9TQbVdfJ9nTPKokZOd6RIhohfzPhkbtCQygGIueMqIO4u+6pE5Qq
 Q2jVemQlM88gpbuaKbJb9vfE+DA8Wt6cf+rXpBqbWylHe1eZMTtSrilbfFA9XxRCQmYbbh8WB/J
 uHN2E5TQo/OWjkELw7sB/eVfQc/9FfuETuCGsn9U=
X-Proofpoint-ORIG-GUID: HKOPWf-YYj5SKjIT7GfJpjMM9l58Ug30
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA4MyBTYWx0ZWRfXwnyPdK5VAici
 0r6/jZufs2Jh+o2TTBgDSFYrVO79DYyU/rAWSg6DO0wOa5zek721p/2u0SBDgX9yAzehu3pT256
 ixkUP1Cx4eN+B9Cwhg6Xrq8ZHSA9MRjkA7YY2DhEtNAsm31HBKqY
X-Proofpoint-GUID: HKOPWf-YYj5SKjIT7GfJpjMM9l58Ug30

Hi Greg,

...
>> Signed-off-by: Srinivas Eeda <srinivas.eeda@oracle.com>
> 
> For some reason you didn't cc: Todd on this, trying to sneak them in
> here without them noticing?  Please fix that up, AND get their
> signed-off-by on the change for obvious reasons.

My apologies for missing to cc Todd, will send a v2 with his signed-off-by

Thanks,
--Srini

> 
> thanks,
> 
> greg k-h
> 
