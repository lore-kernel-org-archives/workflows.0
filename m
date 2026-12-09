Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796799111;
	b=cvSkloogpJhb+afzcVoAElwWbbJpK9p/sN7bhZxwQEX/pB9hNTZpBM+QhNtwGOyXC4SG
	 /D8YpTPDesQBvseWZcxTaZAeJ9dUfSy4gnDdR4hXu1pmjY0P/bVLqgVPxDS6YSXe4nI3X
	 E8f4rqL8Q7sXx97QqR9WCUZ524bzTPpmb1L+WgHz/OwxvvKldwfIE+vb9CFuoBWDJeFH8
	 89EZjHJYtLu9pNJjrPZZJ5sQaR1FLhBemUNNUHt1XFD8+BczjKpi1QmaUd4ArL4YV2A3o
	 MlcPAe247T9W93Otbb9Pzo7oB1Dw78rUYMj5J+RYcRw/h0K8Fg5ksozUnKXOmx3ZXWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799111;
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
	bh=dIBu8BCOlzmjecETkXAEKZEptyuGlLkOMQKqs6tVqDE=;
	b=wUEUT73n68kaSdWQJrp9BklvjmJeYhXqbw4p3r77g9yg1qyu/dH91xU5qyCev0/MlVO4
	 V3crgMwZhLWvD9uaISO5XVf59IKyhAbuTVfo1FZwM5vwDyouGy0XkNTHCqQVphAfpPSlb
	 NMAqgXcPDEEGDR2LAgXHXcXD9gdqVqAgNzCsSPr0TbKu6RHqqTOjoAmzSt/RHZpyVrcy5
	 eakl45h910qitx6VDNg76Gxb4mPJeUHHiFpwn+G8AC/O7nLw1xa7BCp0C0d0FdIdEEXSv
	 iwXVjskbBVk+jYeL+KeaynrvEkJGFzaosSukubR+QDMhofrwpaPS/pEPuqf2IUHa5gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UOLhmE+7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.10
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012010.outbound.protection.outlook.com [52.101.43.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15EE606A31D;
	Wed,  9 Dec 2026 06:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E15EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UOLhmE+7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jcGgR1c2AuLS7/ibbwtVJKiTCHXGnMgRG8Sw4rrtrGoZHOg/A6GRkhlIuj+GRxuOj/N9OtX/sSaZzjtaX5EfKXhJJ/WFZjP1M9flM59DEqIBWzSnU7B+4CjfTnmQIgPw18JQceAAN9M8suDrO4GUKZTXB7q/bKbjTOvrfUJWIQ6pZb5JPVQpL7W3Gh5HMaekc98CuAOU2/pyZ/E9TaxchsE5VVa01jYn8jbYAfToT+l50+UNbpvGd5CDOd8MzxKL0H19YjSgr1FYBJYTzj7n3KjCbHvt2Gjg9ruhwDVbbVXQMUTR9CfunEHHOYwAllgZl5HD8HkPgbgqnLSk7uPMUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dIBu8BCOlzmjecETkXAEKZEptyuGlLkOMQKqs6tVqDE=;
 b=QaC9RcAsg/GBoapW/jZ5wDrBK+Nv4O+8Sbiu7w4SlAZ2rIaYvNv39vVC8SBL1prKuqkHV7aLl/O4aTYM08vcOZlZKb83SaZK/08RKoWFr4iN/naGAwn0DJiwntO+n8do0WtssDf1ApLBESrcY553ODqst2LXrIcxdt5wUSTurgotSewSGg4cRUsKrqMnAUPDXg1nGmzHFGUpoOmh1bka8NS5zliJBCH0rYpH99waH8MMjxBdanEe18PJNugkAwaSX6bE5kNbwNBDvnKH43rEkljiLjoS0SXkig9tER5ZAufJtHhuAHsXwpkrjLpdDdxn6h1Le8zZbCSAHKrI+L2ACw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dIBu8BCOlzmjecETkXAEKZEptyuGlLkOMQKqs6tVqDE=;
 b=UOLhmE+7w6q76y++LybdhKR/39OjSsxlcKHQRYcHPyS1AwcI98AXiEk5WXTZnxWtQKNxiIhOPPizSeuBUUzZQQyxvp9flGETvPLJaTxTYaF9cryd/vUZT6HChh8fpEnYXRN/19yKDePDOaNcHhCWXK1sZWFioUC6NDPh2+fztv6AXtBYFJ3ygrYio3Nfb1jepaADR+VBN6s6GHdzPVqyC0Qjg0okK7rlpchYIwj5fI5FnNsHYuWWGMlQ/btoVvgi1T8Hgt7wuj1ApnOacP9m0ccY54vnEAXDGqE46eKEhiRNFz4GBAzTDOPM+ogokyOM3RnUhhz49OtUKs2J9Rwakw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by DS7PR12MB8370.namprd12.prod.outlook.com (2603:10b6:8:eb::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 06:51:46 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 06:51:45 +0000
Date: Wed, 9 Dec 2026 07:51:34 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>, workflows@vger.kernel.org,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, w@1wt.eu, sashal@kernel.org,
	rostedt@goodmis.org, tj@kernel.org, konstantin@linuxfoundation.org,
	ljs@kernel.org, laurent.pinchart@ideasonboard.com,
	kernel-team@meta.com
Subject: Re: [PATCH v2 2/2] docs: coding-assistants: Tell assistants to
 search the lists for an earlier fix
Message-ID: <axj6dhTYcwJt1NvX@gpd4>
References: <cover.1796791543.git.chris@chrisdown.name>
 <cbfafb59e6bbc9a272cf03df5d227502f929ea0a.1796791543.git.chris@chrisdown.name>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cbfafb59e6bbc9a272cf03df5d227502f929ea0a.1796791543.git.chris@chrisdown.name>
X-ClientProxiedBy: MI1PEPF000008CA.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::435) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|DS7PR12MB8370:EE_
X-MS-Office365-Filtering-Correlation-Id: 70c948d8-c0ac-4d06-7ef4-08df55c0e3b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|18002099003|22082099003|10067099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261021130227099003|261021135927099003|261021133027099003|261026135527099003|261022115727099003|261022075727099003|261022113327099003|261026121527099003|261026140227099003|261026130827099003|4143699003|11063799006|56012099006|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	Tp4FrwK5+/0tWrjfm/FLww6gW90zRPD4tERO7AUn3oEK5CBg7X56dZEa5lbc+iHGcF4ITnflbSMmr7bKmEygcMMfdBIn5tUh6Ch9SMF4CZAau5dqS1mB8kviYv6yVBLKq6xHm8RwE8CDUQDrcShXXVOH5Zhx96Q6lhuZ8Cqj0nEHhs2jP8oPPmCyRt4DBY8wuLw3bnnxirSJw62KvXLbsBhUZ55eL/vw6K31Mm0kVHgppq/fwHAg8HVboFY4Pl6Tb0Qh6Lf4vmp+SiMSEdEz76wd9Y73W74iTjp5H+tGc6Q9CfMD4PVMPeowOFoo0RMNvkyANHhSCMCXlfAD5DmnyHdqqGfsjqioVL/qaRUBlPuNCrE0aWYwi8yyKLJY97Eqoj6gKTIx6CyjKer8pbHWAkC+XBtfVecUCzvqwuEeJvCBtpEkq2dezftdnWJpx3xJDMjp2EGbCKdm+zhOohKR9osEvL0YzM6VLkIY7D/ufFEVCUoBt4uf083JdyAvX5wxxvvPzMYMzqeWhIavQ0ZpVSAyFXapVClGspz2qd2LwLPcPLzTR+qL6MWXVqTJ9311FAILwz+mW7unurP3gtTJrJjUSvBWdBoppZTbkIUBIbMixmq9OvaU64G+q8Qe9hGzEeLAZRFDFDj8dVKKTKS+dHpwrAP8q5eC/4XT+L6KrwY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(18002099003)(22082099003)(10067099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261021130227099003)(261021135927099003)(261021133027099003)(261026135527099003)(261022115727099003)(261022075727099003)(261022113327099003)(261026121527099003)(261026140227099003)(261026130827099003)(4143699003)(11063799006)(56012099006)(261028144727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?o5t5n13On/osdcEkek8rv3kIMhlgZQhn59Lj/eo7jnN+YF8giAmfsHbkKpmo?=
 =?us-ascii?Q?rJmcT2OnXJyuykVvuQNVl8SBrKKBZ76v344MbL+VyLaknduPA22QOgQV1XmV?=
 =?us-ascii?Q?WGnOr3TfYetKFLirIMxzmbqypjnTa1T+iKVs6tzUzB2emu3D7lKMK37QVKf0?=
 =?us-ascii?Q?Vvn8VGm0Os4U2fzBfTqpZ69/mOD1BOguMrX99FUa17q29nNbYVH9PIMjXL9i?=
 =?us-ascii?Q?Kf7Np5KesCfjddIeRYaHre41NNlRml6thw3D+m46bwcRRRBn9jfWoTcqR6OR?=
 =?us-ascii?Q?7+cJGg7w3gV1pRF+MAuHRBlAqfvkJq02TLKsJrCi4npIqASIG0TOATAms0Ww?=
 =?us-ascii?Q?Ec8duBEticC3JDQltsdnTpz4FCL7/Ei0kt57urgXNASUPou+CVM4P4ERxCB1?=
 =?us-ascii?Q?IX+OqfLFUZCuEyaLemDVw2vVDF0tx+EziNW3wuaCOnkLeweozjeoRc/CziWo?=
 =?us-ascii?Q?Q3Yo5T52Le0/8GVvmPG3VPL6PGjuKAveUWfSCJbKYLYdfbMNyBfNA+po5UJZ?=
 =?us-ascii?Q?TqTmLddHUAVUPvIlO06W5RIocN/392js7Im8AgBa5sM3mg8EkbM2q4s7wAIw?=
 =?us-ascii?Q?RUniduQ8WDQfvV+zIQsQRusNNewcKbUs1B+aO7yWPMKF7ONg+q8tgsC5cneu?=
 =?us-ascii?Q?wQCrnS+Xfm/EJxsbqtpKcrAOtu/EErEYVMlcvuWVLr97xUgwIVHgahyYJ8ka?=
 =?us-ascii?Q?0KBAJVW5YqWAeWEKf9olQ5jI4LMRKRkbqXsQEOsHJPFVirXCjuCMCByzf4ds?=
 =?us-ascii?Q?1KgpFbzfGLusZiefsKZH4rPCxDr1W4D7jSugO6yiLRIiFLfoTwKdT1zd0XXa?=
 =?us-ascii?Q?oxUl6sXJoJ04ebCF/4K7rbLGXijMmFcdcO7MzgVN9yxc9fxY0JMA+0ITQfN/?=
 =?us-ascii?Q?dSClR3+nph9HiQhfH6h0wx00gCXJvfkJaI7tq7TIb99OdlN35DP2ucX433as?=
 =?us-ascii?Q?iNlaOEvWF5ei9SDwWccCelNCEFrZBbq6q/DoTfpoSIE01725qWREvRnNeKEp?=
 =?us-ascii?Q?3f9DWlJvS11s2wv2joEbXnhIrwJkqYqnHFppH6rLPz5jPJ03v729B74rZbGP?=
 =?us-ascii?Q?wBKJeRhyx/FCan8a0egcniVG337x8cK3AVjhOdAbaXTLm+ym0O1GigI4tyLg?=
 =?us-ascii?Q?PpDQiruNd13y9F05OBfaiOwpO17CQX76Ih3+GsxUO3/1w+RfT3IEHUmX78wg?=
 =?us-ascii?Q?EUJs74w/7l/w/EPdF8sKkuPPB1Z7FAIsDnQUWS6nMTWZYvCCcmQ5bfuBaQ/H?=
 =?us-ascii?Q?9nCjEeojVGQUxvbLcfrrm2lyKSM//gnSpGisjSSe4cx5Gw/95dj5HR1atz6G?=
 =?us-ascii?Q?UA5snB/SyPe07nt06kG16ho6rBRFM1WUnkoXPLOyE2LQKwbtVz9qtEtGIl4e?=
 =?us-ascii?Q?v8w4BI7MqKZPRQLpwx6ogjikcfnX+Ah7oDHKSig5EbXDpzhi8vmCzXeK10Q+?=
 =?us-ascii?Q?rD+StDJ2OS2vGl7GC85IdqcT8pGmNqgGf2iC1/k88x1Vy9V23cNcOG9Lauyj?=
 =?us-ascii?Q?AdYeHUIcpZmr/AVwSx/gm0Sqk4CVLN0K6xZuV2RGgYvwan3LwPt9BiWa/Fab?=
 =?us-ascii?Q?sc+VYMH1yqa0moMGDpHB3ANpWWqUysxJcGsvmSwdJgMdVZu2dxWCL6NWSDp7?=
 =?us-ascii?Q?zQi5BDLHS09uMON5LyD2+m07OTQoAigeOIBvOx8fziuxWvV1beDfIvHJWJy4?=
 =?us-ascii?Q?YfnmHDFNCpFqI38FluQroHAgP0gzaLMExIxTrbmy4g9XsUk0cEhs4/OeP4Oj?=
 =?us-ascii?Q?dbSCH2lerw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 70c948d8-c0ac-4d06-7ef4-08df55c0e3b9
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 06:51:45.4314
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HYtZg6wvy1XUhjb4fL8wyDhut8wkLNN1dWK128IIKYn1WLLmUDNjLgjeJnkVUgSM8ADTouTYyTU2P1RWpAyTzA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8370

Hi Chris,

On Wed, Dec 09, 2026 at 01:26:28AM -0500, Chris Down wrote:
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
> ---
>  Documentation/process/coding-assistants.rst | 30 +++++++++++++++++++++
>  1 file changed, 30 insertions(+)
> 
> diff --git a/Documentation/process/coding-assistants.rst b/Documentation/process/coding-assistants.rst
> index 562ebf3114da..53d669f6581a 100644
> --- a/Documentation/process/coding-assistants.rst
> +++ b/Documentation/process/coding-assistants.rst
> @@ -54,6 +54,36 @@ these steps:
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
> +   If an earlier report or fix exists, stop here and tell the user about it.
> +   If the archives could not be searched, say so explicitly.

This seems to tell the agent to stop from writing a fix even when the
earlier report has no pending fix. How about rephrasing it this way?

 If an earlier report exists, share it with the user. Check whether a
 pending or merged patch addresses the bug in the affected tree. If so,
 link to the patch, explain what was verified, and skip writing a
 duplicate. Otherwise, write a fix and verify it. If the archives could
 not be searched, say so explicitly.

Thanks,
-Andrea
