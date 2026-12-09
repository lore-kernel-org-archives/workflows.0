Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796841116;
	b=DrGisS057tQztMrkERbLJdRHLgELGYa+ZLsxmVJX5a9wnHLsJBIHaUEenw3NhCWS9Art
	 d1F1wlMXxYBRonQN8tcR0LiQtOIexN9JDX2SRJH0A4GV68VNz6tOkWvEuJLb+gH0wKYXl
	 Sdf4gcjh/RqtHjsC+gcGNBJ5Hv+yTxxpzEJ2RhAxv4fdHJKWvVPkOx2E4ZIX+bG6115Ru
	 q185VdVexNpS5G9n+meWWWej1zPRtR8Wp/jgr2Y3uOGUyQtgiCyDtShxbFlBti6eRbkUO
	 qdqIvJwhe2UC4uMZjYSaT5LmF406SGj9UD/aXWfTm8xBHKzRqA0rfFtJQuvc2Mq2tew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841116;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=zhKIpiCX+zkcbPhIkweu9bOA6Hqz1v+nR8VTovKJFqI=;
	b=IgV6NC57VjrvOxDGYMw4P1DywfDSBU9lKg/yPT8aXqfce5/ciuDGVPH7X9v4HPHD4Tcm
	 IJHS2Du/TPNxCG1VfsBtDiH2k9yarbBD9XyP5JpgLQnGiYCjqR4EyxJnI9GJpAcb4g9Hd
	 g8TaheFBUnfuGLgd/U/HWkL4xPinsoHnZ7EGWMYvvWZWkMizc1WHhhcDMCHfi5DEhM7EA
	 9LyK2V08UtOCWmd00xYkf6RxWxFCsDxIrd5ZJhtPqa2vEVySbnWvURY8jeFz2U8C5s5Ve
	 fM6Sr3IXPtc5SuosorlK7VLnmV/GktSpUuwZrAD2+Sum9kmXZcapuq8hdnaXGgA+F9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NdA4d9Vw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.42
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013042.outbound.protection.outlook.com [40.107.201.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7836606A31A;
	Wed,  9 Dec 2026 18:31:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7836606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=NdA4d9Vw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Oy5xcaD1epavYtyTHlRn78m0Au4YkgS/tefcc2fBsxeb8zHlpz4pZMQl6/g/2ny63XjScj/yy5uC1ECzcYVvElDa+CAgwk28Y56ZtWSOadnuhXiu4s3W8BZ6NS9NClxmV1VtqRwNbk3j2bs0EYemoEkYJsQai1ebuH+luxzgL2QFiUbpRLlh0lU/YnTi+BWzuJVJ0QhjLZNG6732a7KleGgo3L9+FhkyDS1CTHLpKHBdVZsyG+2fepHKUt2YiIGqm96Dn21Wi/6BlL+z1a08Sh60rD0JSdNQOXA6ognlJ4kvUgxvcCVB8jE7jjIW5O6+4Yv0uRSe10Ii4y+ka6hABA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zhKIpiCX+zkcbPhIkweu9bOA6Hqz1v+nR8VTovKJFqI=;
 b=Z+23umff+aKG45Su6fywm/80cJ6qQwwz9szSQtqgRRUUQzik1cJFZJAcFT/wO7IUXSeN2CiQFYQlblbS7NIR2kA6Yex9gsA/69GiqYSeN8yrjPd6vvIDYF8wbHn1ko8cy/0Pak1Z9CAGy39YssQJY01Rv7UaFL+eAOIQBf0cCrGSRJ29u2ChdnXmn6oH+2yAIOH5hGVCF4HoJCBT3IEBcMi/k+JYA3KOB3ljv/RkYacjUS2SjfOVkD8o11BFKFwfYKQuKQXvZ/rz/5Yfr8IiWt5gsK9MsCHHb12OmGrDAJ7P9bFUXZF08n8dKHksIm72Uwgkcwb+zsx0QVh5YKXV7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zhKIpiCX+zkcbPhIkweu9bOA6Hqz1v+nR8VTovKJFqI=;
 b=NdA4d9Vw/Z/VDxqd77GI4nxKu7j2CKHPivvlyKN6s14ux9BTZnNkn2bufw1HE/e0gKIu3PFBdo40aPPe3+82pFD4fw0l1ceSoyu3JMUGwGZUoqffKHu772sSAXnR3WP+3QH4eJV5WrAdonqnTb4Btnjw3GFtDXHyFMLDmFepQRIM/Fvf2AY7mNQQM8wtQWk6++u+d4dpJu1/j4BCz/TYR9JsHq3odC/PwFzl3zJC2dm41VX9CkfN4zyH8Gn9bquXS0BpW4gFmdFNxRjSZWuM7aqqlO7o/hYgSGDMzX26+698Xz6uJnbWk7S/P77xnutVDRTYnXaG5G0VqdNZlMnucA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by DS2PR12MB9822.namprd12.prod.outlook.com (2603:10b6:8:2ba::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 18:31:49 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 18:31:49 +0000
Date: Wed, 9 Dec 2026 19:31:34 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>, workflows@vger.kernel.org,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, w@1wt.eu, sashal@kernel.org,
	rostedt@goodmis.org, tj@kernel.org, konstantin@linuxfoundation.org,
	ljs@kernel.org, laurent.pinchart@ideasonboard.com,
	kernel-team@meta.com
Subject: Re: [PATCH v3 2/2] docs: coding-assistants: Tell assistants to
 search the lists for an earlier fix
Message-ID: <axmehjz0WBktnRli@gpd4>
References: <cover.1796838321.git.chris@chrisdown.name>
 <bdaf63c4b6e0df3f95fab4ec406813a4b9396a00.1796838321.git.chris@chrisdown.name>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <bdaf63c4b6e0df3f95fab4ec406813a4b9396a00.1796838321.git.chris@chrisdown.name>
X-ClientProxiedBy: MI0P293CA0001.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:290:44::16) To BL1PR12MB5174.namprd12.prod.outlook.com
 (2603:10b6:208:31c::19)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|DS2PR12MB9822:EE_
X-MS-Office365-Filtering-Correlation-Id: 04a98988-7fec-4ac4-9d74-08df5622afd2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|7416014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261028144727099003|261026121527099003|261022113327099003|261022115727099003|261026135527099003|261026140227099003|261026130827099003|261022075727099003|261022105027099003|261021135927099003|261021123027099003|261021130227099003|261021121427099003|261021133027099003|261009223027099003|4143699003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	ZDtSmA76j7rvPL353wPC3uZ2xs39xetiii3irGXsn4o63QA+E+jz+36jkpL06EdfSGvALcdQy/XeQCL9pC04Bs/hJOF5cNz/pESOLfG/mLHbURYM3pTobSUcOzFTO0MpTCY0V+X6SupgtgjL7W0BUdGED5B8s8h/0KvSEVLNYntW1m6vgxpdbyPJB73X2BLn1e+rldNZf5O0iD0EQtpcocsChH0/fLPfHn/GLhGmQMPirJSS2kOoW7mMTpIS7SgLZV1mvr6elu5+tX0Tu34wNcGYWYHkg4SWIEDm/NjejdTNpjp9e4k4hHfStOa6YhSPTmhOb7+VRYt5eDWe66+iMsPZSrV85N3M+91Xwz0EPu8mLbLzeJCj+aFmiBNoC4sgiwudTfBqlBoB3OyUEoku+AQ50s2lDHP0pLY52/oekmmvofPMDf8/ZrQWw86vHPiH3BKLIx6gTQJ4caq4hgGatbG2zXLO4MJaWvEvQY2FEfXDN9Es4oUm0K24fKYRvWAZu4B76cvPvwopVQ+YCfRacQ1UsUiUfqMB8g5Mgp4ILQzCYzO2BENOWT7inBSG6Z6bGxqxwmgdS5rqBW2kllb0tOQTElqrVVMp4y9cJN0NNVZ2J+Qml+1PUeFI4DQjHWaTAjbx9rsJ9cEBiPIMtyIW7RIG1bzcZPsSCCC6juKcRNA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(7416014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261028144727099003)(261026121527099003)(261022113327099003)(261022115727099003)(261026135527099003)(261026140227099003)(261026130827099003)(261022075727099003)(261022105027099003)(261021135927099003)(261021123027099003)(261021130227099003)(261021121427099003)(261021133027099003)(261009223027099003)(4143699003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?/772HoTzQHUXq2h76NqgEv89/q5bVdTtF+jKjg92VlGAO4CeYzZYSZt0g9X7?=
 =?us-ascii?Q?cPbnkzpe9TYmugLbIMkBarhg2Eeu0DFK3VcY1ls8xFa7yftRiJkKHiB481a2?=
 =?us-ascii?Q?RMGLQizvA+edbsS9j3v464MS4SXc4QGZC0iuYOfxYgsUZbZ34TSZVXYRoUsm?=
 =?us-ascii?Q?15tUs1nPR6/sE08KadIZXFAk55hqMs0krglybZG+3D3QfbRIL5FRfTlnYK6w?=
 =?us-ascii?Q?/YPIm8RGz8Ud4EhHr6/sbXhtcj14qldEJS6xSvA1g/6GnsCn5p5sxl7g3x8h?=
 =?us-ascii?Q?rEeYd9SQ6QtyoJ19C6aJ9C/mNtOzDAgPCUmi6q2W8/0CPjdwvS6OXX0qgfOc?=
 =?us-ascii?Q?JcngXMk2ifUQqmhUTOdMWRLjhxPypqMRh5sLMTR3JVq8btMY1VBUWDV+cAXp?=
 =?us-ascii?Q?JAdJ4zTgtuWLU5C8rV6QBDS44kyP3mY3WhuSKp/JJlSxJeoHftZbb4UeUFlR?=
 =?us-ascii?Q?CYkB0L/VqMbxJIWCvqo9AzbqBW3h5zr8n5iIZMncQRDCww9hMrvdq77S9xX1?=
 =?us-ascii?Q?I/QGEO2T0Ky0iCafCdD672MtdfVKE1Kw23w7UqvZttwAWuqSAOZalHB5SHZQ?=
 =?us-ascii?Q?hd8IRz1ZjhrrRVgA6p4Bqv+FkzT6xnr81K5EVQUsWeDLhWi/S30lE3uv3TM6?=
 =?us-ascii?Q?NBfVuArbHgk0uBn6bGemlVXbvEe35WJXWquiN/tft/2RIS4UKGWkbfipKcXy?=
 =?us-ascii?Q?kOtzvn+T8iyeJ26GtAJUjLv1EjH/M4llJyE1YVe4uAHxjJIu0kb4GFtxnOQF?=
 =?us-ascii?Q?dm3/P4rUf3VtHx+LuOu9rhvDPo9EHGdvktq6h/4uCubTbb+V60kQvYkIfe4B?=
 =?us-ascii?Q?5bRkyCYvEb2HzAP2NG+qvtajBKX9L/QXztqcet/yC6BTSIVKFTl3FvdS0SlD?=
 =?us-ascii?Q?zLr1pJZAtH0+sbEffzqoL1yMhTQF3wHnkeQmyh4TqOk8jnswG2GtrqLc03qH?=
 =?us-ascii?Q?qOWe8tVEFNhYIrkQ5jg5CQYz71c4lMRTyljIT4GEzIonUo3cdOzJEmun+8Ci?=
 =?us-ascii?Q?HFyPSViwF9AuhuqXixzrfeUG3/MvBtddBr1+JtA0ZbV1o5ezkSHczZJT8Znv?=
 =?us-ascii?Q?fsxwbxWRxIcncy2t7KQTvaUyXNs1RG/21AnylI/G5slD0BNh9m+d43c37n12?=
 =?us-ascii?Q?csmvMtUO9CdQDIMW4WOVx81hbGSFsvlm4M/e5dy3gnm/k3wfuuKQSpa+UFTz?=
 =?us-ascii?Q?O+Rb4m/qjI6pVUiXbQgWvxQcUR5jZDtRHGQtnOkrlg3CsDFfX/x7xAxymuSF?=
 =?us-ascii?Q?FDgAGMd5sdXxb2Rp5jO0D4OfOrdlDxG7CJ8VVp6dewcGH5Hw+msI7XRZMizz?=
 =?us-ascii?Q?pdVJfMTppAsOiy7v/HbAjziKAYEGdV2OqFwP9jN8snJKq4hAVp1U7zgHgk9G?=
 =?us-ascii?Q?UCNpQlCS1RDdpMwsUhbQBdzMHRBdU/5qCu52kNflgOIuQRtAfIjd2XFHp2J3?=
 =?us-ascii?Q?oY3tT+ftOIn/+52NgXbgSony9GonUHhTP7zCsonbV3j6qVQcjlEEJmQPUWMO?=
 =?us-ascii?Q?EtLOS4JaviNZIQRCA2VNyEUZPc8qLyF+w6Ths83mg4oy4ikvtz7taVMU0+QQ?=
 =?us-ascii?Q?zVTHpScwjyp97mRrobHI/ogGynDi6AQLZYduSzqzOvxMhLeYCnr+6YpnM77N?=
 =?us-ascii?Q?ojpQrUj0AyqIa5aGHkJjbde0Ljit71H7kteeLaXt3fVx+FnXGtkVSOF2dk5d?=
 =?us-ascii?Q?BdkCCRc6979LRL7aHaAD2y7m+93bx9hzZk/aTT9rtZCV5Qh1zeLqwC8qH9U3?=
 =?us-ascii?Q?gtrlkG348A=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 04a98988-7fec-4ac4-9d74-08df5622afd2
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:31:48.9880
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ofOdP/TNxBjQbWTVaUKJeRi1SN3CLwbsjcNDvK6FRR5/NsKKfs6BztPi4JKvE242jVCmQbjJfGc0OhN08j6nhQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9822

On Wed, Dec 09, 2026 at 01:13:23PM -0500, Chris Down wrote:
> This would have helped recently with a sched_ext fix [0]. In that case,
> the LLM checked that v7.4-rc5 still had the bug, wrote a reproducer and
> fix, and the patch was applied shortly minutes after it was posted.
> Unfortunately it then was backed out shortly afterwards because a fix
> for the same bug had been on the list since May and was acked in June
> [1].
> 
> Obviously this isn't really deterministic, but in my tests with a few
> existing pending patches that aren't in the tree, this does seem to
> cause Claude Code to notice that it is doing work that's already on the
> list.
> 
> Link: https://lore.kernel.org/r/20261204093507.424049cf@gandalf.local.home [0]
> Link: https://lore.kernel.org/r/20260624091648.271891-1-quzicheng@huawei.com [1]
> Signed-off-by: Chris Down <chris@chrisdown.name>
> Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Reviewed-by: Konstantin Ryabitsev <konstantin@linuxfoundation.org>

This looks good to me.

Reviewed-by: Andrea Righi <arighi@nvidia.com>

Thanks,
-Andrea

> ---
>  Documentation/process/coding-assistants.rst | 35 +++++++++++++++++++++
>  1 file changed, 35 insertions(+)
> 
> diff --git a/Documentation/process/coding-assistants.rst b/Documentation/process/coding-assistants.rst
> index 562ebf3114da..cabdd16f6345 100644
> --- a/Documentation/process/coding-assistants.rst
> +++ b/Documentation/process/coding-assistants.rst
> @@ -54,6 +54,41 @@ these steps:
>     attempting to create a reproducer to demonstrate it. Lacking it may cause
>     the report to be ignored, as many unverified bug reports sent to maintainers
>     happen to be invalid. Stop here if it finally looks wrong.
> +#. Before writing a fix, search the mailing list archives for an earlier
> +   report or fix of the same bug. This is important, because patches that were
> +   posted but not merged do not show in the git tree. You can use::
> +
> +     curl -sG -A 'coding-assistant/1.0' https://lore.kernel.org/all/ \
> +          --data-urlencode 'q=QUERY'
> +
> +   which returns a short list of matching messages. Keep the ``-A`` option:
> +   lore.kernel.org may refuse search requests that use curl's default
> +   User-Agent. Combine these search terms:
> +
> +   - ``dfn:path/to/file.c``: patches that touch a file
> +   - ``dfhh:function_name``: patches that change a function
> +   - ``abcdef123456*``: the start of the ID of the commit that introduced the
> +     bug, as used in Fixes: tags (keep the ``*``, because tags may use more
> +     than 12 characters)
> +   - ``d:YYYYMMDD..``: skip messages older than this date
> +
> +   To read a thread from the results, use
> +   ``b4 mbox --minimize -o- MESSAGE-ID``. If b4 is not available, fetch the
> +   whole thread as an mbox directly::
> +
> +     curl -s -A 'coding-assistant/1.0' \
> +          https://lore.kernel.org/all/MESSAGE-ID/t.mbox.gz | zcat
> +
> +   or a single message from ``https://lore.kernel.org/all/MESSAGE-ID/raw``.
> +   MESSAGE-ID is written without the angle brackets.
> +
> +   If a fix for the bug is already pending on the list or merged in a
> +   maintainer's tree, stop here and tell the user about it instead of writing
> +   another one. If only a report exists, read its thread first. Stop and tell
> +   the user if someone there is already working on a fix, and otherwise carry
> +   on with the steps below. Link to any earlier report or fix in the final
> +   response, so that the user does not miss it. If the archives could not be
> +   searched, say so explicitly.
>  #. Write a fix for the bug. This part is not optional: except in a few very
>     rare cases, an AI assistant able to find a bug is able to fix it. Note that
>     fixes written in the same session as used to find the bug will generally
> -- 
> 2.56.1
> 
